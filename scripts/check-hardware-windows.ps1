# Ranked By Task - read-only hardware check for Windows.
# Prints RAM, GPU and VRAM information. Does not install, write or upload anything.
# Run: powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\check-hardware-windows.ps1

$ErrorActionPreference = 'SilentlyContinue'

function ConvertTo-GiB([double]$Bytes) {
    return ('{0:N1} GiB' -f ($Bytes / 1GB))
}

Write-Output 'Ranked By Task - hardware check (Windows)'
Write-Output ''
Write-Output 'System RAM'

$os = Get-CimInstance Win32_OperatingSystem
if ($os) {
    Write-Output ('  Visible to Windows: ' + (ConvertTo-GiB ([double]$os.TotalVisibleMemorySize * 1KB)))
    Write-Output ('  Available:          ' + (ConvertTo-GiB ([double]$os.FreePhysicalMemory * 1KB)))
} else {
    Write-Output '  Unavailable'
}

Write-Output ''
Write-Output 'Graphics processors'

$reported = @{}
$nvidia = Get-Command nvidia-smi -ErrorAction SilentlyContinue
if ($nvidia) {
    $lines = & nvidia-smi --query-gpu=name,memory.total,memory.free --format=csv,noheader,nounits 2>$null
    if ($LASTEXITCODE -eq 0) {
        foreach ($line in $lines) {
            $parts = $line -split ','
            if ($parts.Count -ge 3) {
                $name = $parts[0].Trim()
                $total = 0.0
                $free = 0.0
                $culture = [Globalization.CultureInfo]::InvariantCulture
                $style = [Globalization.NumberStyles]::Float
                Write-Output ("  " + $name)
                if ([double]::TryParse($parts[1].Trim(), $style, $culture, [ref]$total)) {
                    Write-Output ('    VRAM total: ' + (ConvertTo-GiB ($total * 1MB)))
                } else {
                    Write-Output '    VRAM total: unavailable'
                }
                if ([double]::TryParse($parts[2].Trim(), $style, $culture, [ref]$free)) {
                    Write-Output ('    VRAM free:  ' + (ConvertTo-GiB ($free * 1MB)))
                }
                $reported[$name] = $true
            }
        }
    }
}

# The registry often stores the full 64-bit dedicated memory size.
# Win32_VideoController.AdapterRAM is a 32-bit value and can under-report
# cards with 4 GB or more, so it is not used here.
$driverMemory = @{}
$displayClass = 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}'
$keys = Get-ChildItem -LiteralPath $displayClass -ErrorAction SilentlyContinue
foreach ($key in $keys) {
    $props = Get-ItemProperty -LiteralPath $key.PSPath -ErrorAction SilentlyContinue
    if ($props -and $props.DriverDesc) {
        $value = $props.'HardwareInformation.qwMemorySize'
        if ($null -ne $value) {
            try {
                if ($value -is [byte[]]) {
                    if ($value.Length -eq 8) {
                        $driverMemory[[string]$props.DriverDesc] = [BitConverter]::ToUInt64($value, 0)
                    }
                } else {
                    $driverMemory[[string]$props.DriverDesc] = [uint64]$value
                }
            } catch {}
        }
    }
}

$adapters = @(Get-CimInstance Win32_VideoController | Where-Object { $_ })
foreach ($adapter in $adapters) {
    $name = [string]$adapter.Name
    if ($reported.ContainsKey($name)) { continue }
    Write-Output ("  " + $name)
    if ($driverMemory.ContainsKey($name) -and $driverMemory[$name] -gt 0) {
        Write-Output ('    VRAM total: ' + (ConvertTo-GiB ([double]$driverMemory[$name])) + ' (reported by driver)')
    } else {
        Write-Output '    VRAM total: unavailable'
    }
}

if ($adapters.Count -eq 0 -and $reported.Count -eq 0) {
    Write-Output '  No GPU information found.'
}

Write-Output ''
Write-Output 'Integrated graphics share system RAM. Check Task Manager > Performance > GPU'
Write-Output 'for dedicated and shared GPU memory if a value is missing.'
Write-Output '1 GiB = 1,073,741,824 bytes.'
