# SPDX-License-Identifier: GPL-3.0-only
# Build from source with .NET Framework 4.x. No network access is required.
[CmdletBinding()]
param(
    [string]$MediaDir,
    [string]$Out,
    [switch]$CodeOnly
)
$ErrorActionPreference = 'Stop'
if (!$MediaDir) { $MediaDir = Join-Path $PSScriptRoot 'assets' }
if (!$Out) { $Out = Join-Path $PSScriptRoot 'build' }
$compilerHome = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319'
if (!(Test-Path -LiteralPath "$compilerHome\csc.exe")) {
    $compilerHome = Join-Path $env:WINDIR 'Microsoft.NET\Framework\v4.0.30319'
}
$csc = Join-Path $compilerHome 'csc.exe'
if (!(Test-Path -LiteralPath $csc)) { throw 'Install .NET Framework 4.8 to build Starfall.' }

$Out = [IO.Path]::GetFullPath($Out)
if ($Out.TrimEnd('\') -eq $PSScriptRoot.TrimEnd('\')) { throw 'Use a separate build folder.' }
$media = @('Starfall.mp4', 'Orbit.mp4', 'Still.png')
if (!$CodeOnly) {
    foreach ($file in $media) {
        if (!(Test-Path -LiteralPath (Join-Path $MediaDir $file) -PathType Leaf)) {
            throw "Missing $file. Extract the media package into assets\ or specify -MediaDir."
        }
    }
}
[void][IO.Directory]::CreateDirectory($Out)
$icon = Join-Path $Out 'Starfall.ico'

# A scalable four-pointed star and a violet orbit, rendered at four sizes.
Add-Type -AssemblyName System.Drawing
function New-StarfallIconFrame([int]$Size) {
    $bitmap = [Drawing.Bitmap]::new($Size, $Size)
    $graphics = [Drawing.Graphics]::FromImage($bitmap)
    $png = [IO.MemoryStream]::new()
    $rect = [Drawing.Rectangle]::new(0, 0, 128, 128)
    $brush = [Drawing.Drawing2D.LinearGradientBrush]::new($rect, [Drawing.Color]::FromArgb(79, 65, 180), [Drawing.Color]::FromArgb(19, 16, 53), 75.0)
    $pen = [Drawing.Pen]::new([Drawing.Color]::FromArgb(202, 188, 255), 4.0)
    $main = [Drawing.Drawing2D.GraphicsPath]::new()
    try {
        $graphics.SmoothingMode = [Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $graphics.ScaleTransform($Size / 128.0, $Size / 128.0)
        $graphics.FillEllipse($brush, 2, 2, 124, 124)
        $graphics.TranslateTransform(64.0, 64.0)
        $graphics.RotateTransform(-31.0)
        $graphics.DrawEllipse($pen, -61, -20, 122, 40)
        $graphics.RotateTransform(31.0)
        $main.AddBezier(0,-51, 6,-14, 10,-8, 37,0)
        $main.AddBezier(37,0, 10,6, 6,14, 0,51)
        $main.AddBezier(0,51, -6,14, -10,8, -37,0)
        $main.AddBezier(-37,0, -10,-8, -6,-14, 0,-51)
        $main.CloseFigure()
        $graphics.FillPath([Drawing.Brushes]::White, $main)
        $graphics.FillEllipse([Drawing.Brushes]::AliceBlue, 26, -39, 11, 11)
        $bitmap.Save($png, [Drawing.Imaging.ImageFormat]::Png)
        return ,$png.ToArray()
    } finally {
        $main.Dispose()
        $pen.Dispose()
        $brush.Dispose()
        $png.Dispose()
        $graphics.Dispose()
        $bitmap.Dispose()
    }
}
$sizes = @(16,32,64,256)
$writer = [IO.BinaryWriter]::new([IO.File]::Create($icon))
try {
    $writer.Write([uint16]0)
    $writer.Write([uint16]1)
    $writer.Write([uint16]$sizes.Count)
    $frames = @{}
    $offset = 6 + 16 * $sizes.Count
    foreach ($size in $sizes) {
        $data = New-StarfallIconFrame $size
        $frames[$size] = $data
        $writer.Write([byte]($size % 256))
        $writer.Write([byte]($size % 256))
        $writer.Write([uint16]0)
        $writer.Write([uint16]1)
        $writer.Write([uint16]32)
        $writer.Write([uint32]$data.Length)
        $writer.Write([uint32]$offset)
        $offset += $data.Length
    }
    foreach ($size in $sizes) { $writer.Write([byte[]]$frames[$size]) }
} finally { $writer.Dispose() }

$references = @('WPF\PresentationFramework', 'WPF\PresentationCore', 'WPF\WindowsBase',
    'System.Xaml', 'System.Windows.Forms', 'System.Drawing', 'System.Web.Extensions',
    'System.Core', 'System.Management') | ForEach-Object { "/r:$compilerHome\$_.dll" }
& $csc /nologo /codepage:65001 /target:winexe /optimize+ /platform:anycpu /warnaserror+ "/win32icon:$icon" "/out:$Out\AstraStarfall.exe" @references "$PSScriptRoot\Starfall.cs"
if ($LASTEXITCODE -ne 0) { throw 'C# compilation failed.' }
foreach ($file in @('LICENSE', 'README.md')) {
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot $file) -Destination $Out -Force
}
if (!$CodeOnly) {
    $assetDir = [IO.Directory]::CreateDirectory((Join-Path $Out 'assets')).FullName
    foreach ($file in $media) {
        $inputPath = [IO.Path]::GetFullPath((Join-Path $MediaDir $file))
        if ($inputPath -ne (Join-Path $assetDir $file)) {
            Copy-Item -LiteralPath $inputPath -Destination $assetDir -Force
        }
    }
}
Write-Output "Built $Out\AstraStarfall.exe"
