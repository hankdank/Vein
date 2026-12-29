# Optional, per-user registration. Windows leaves the default selection to you.
[CmdletBinding(SupportsShouldProcess=$true)]
param()
$ErrorActionPreference = 'Stop'
$exe = Join-Path $PSScriptRoot 'Vein.exe'
if (!(Test-Path -LiteralPath $exe -PathType Leaf)) { $exe = Join-Path (Split-Path -Parent $PSScriptRoot) 'bin\Vein.exe' }
$exe = (Resolve-Path -LiteralPath $exe -ErrorAction Stop).Path
if (!$PSCmdlet.ShouldProcess($exe,'Register Vein for .txt in Windows Default apps for this user')) { return }
function Set-VeinRegistrationValue([string]$Path,[string]$Name,[string]$Value) {
    $key = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($Path)
    try { $key.SetValue($Name,$Value,[Microsoft.Win32.RegistryValueKind]::String) }
    finally { $key.Dispose() }
}
$progId='Vein.Editor.Text'
$base="Software\Classes\$progId"
$cap='Software\Vein\Capabilities'
Set-VeinRegistrationValue $base '' 'Vein text document'
Set-VeinRegistrationValue "$base\DefaultIcon" '' ('"{0}",-2' -f $exe)
Set-VeinRegistrationValue "$base\shell\open\command" '' ('"{0}" "%1"' -f $exe)
Set-VeinRegistrationValue "$base\Application" 'ApplicationName' 'Vein'
Set-VeinRegistrationValue "$base\Application" 'ApplicationIcon' ('"{0}",0' -f $exe)
Set-VeinRegistrationValue $cap 'ApplicationName' 'Vein'
Set-VeinRegistrationValue $cap 'ApplicationDescription' 'Edit UTF-8 text files with Vein.'
Set-VeinRegistrationValue $cap 'ApplicationIcon' ('"{0}",0' -f $exe)
Set-VeinRegistrationValue "$cap\FileAssociations" '.txt' $progId
Set-VeinRegistrationValue 'Software\RegisteredApplications' 'Vein' $cap
# Windows Open With may use Applications\Vein.exe instead of the registered ProgID.
$application='Software\Classes\Applications\Vein.exe'
$command=[Microsoft.Win32.Registry]::CurrentUser.OpenSubKey("$application\shell\open\command")
if ($command) {
    try {
        $current=[string]$command.GetValue('')
        if ($current.StartsWith(('"{0}"' -f $exe),[StringComparison]::OrdinalIgnoreCase)) {
            Set-VeinRegistrationValue "$application\DefaultIcon" '' ('"{0}",-2' -f $exe)
        }
    } finally { $command.Dispose() }
}
if (-not ('VeinIconRefresh' -as [type])) {
    Add-Type -TypeDefinition 'public static class VeinIconRefresh { [System.Runtime.InteropServices.DllImport("shell32.dll")] public static extern void SHChangeNotify(int id, uint flags, System.IntPtr item, System.IntPtr data); }'
}
[VeinIconRefresh]::SHChangeNotify(0x08000000,0x2000,[IntPtr]::Zero,[IntPtr]::Zero)
Start-Process -FilePath 'ms-settings:defaultapps'
Write-Output 'Choose Vein for .txt in Windows Default apps. If you move Vein.exe, rerun this script from its new folder.'
