<##
.SYNOPSIS
Extract one exact cell from a 5x5 mascot audition board.

.DESCRIPTION
Uses row-major numbering 01-25. Cell bounds are derived from proportional
floor coordinates, so non-divisible board dimensions (for example 1254x1254)
remain gap-free and reproducible.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Leaf })]
    [string]$BoardPath,

    [Parameter(Mandatory = $true)]
    [ValidateRange(1, 25)]
    [int]$Slot,

    [Parameter(Mandatory = $true)]
    [string]$OutputPath,

    [switch]$Force
)

Add-Type -AssemblyName System.Drawing

if ((Test-Path -LiteralPath $OutputPath) -and -not $Force) {
    throw "Output already exists: $OutputPath. Choose a new path or pass -Force to replace it intentionally."
}

$board = [System.Drawing.Bitmap]::FromFile((Resolve-Path -LiteralPath $BoardPath))
try {
    $row = [math]::Floor(($Slot - 1) / 5)
    $column = ($Slot - 1) % 5
    $left = [math]::Floor($column * $board.Width / 5)
    $top = [math]::Floor($row * $board.Height / 5)
    $right = [math]::Floor(($column + 1) * $board.Width / 5)
    $bottom = [math]::Floor(($row + 1) * $board.Height / 5)
    $rect = [System.Drawing.Rectangle]::FromLTRB($left, $top, $right, $bottom)

    $outDirectory = Split-Path -Parent $OutputPath
    if ($outDirectory -and -not (Test-Path -LiteralPath $outDirectory)) {
        New-Item -ItemType Directory -Path $outDirectory -Force | Out-Null
    }

    $cell = $board.Clone($rect, $board.PixelFormat)
    try {
        $cell.Save($OutputPath, [System.Drawing.Imaging.ImageFormat]::Png)
    }
    finally {
        $cell.Dispose()
    }

    $hash = (Get-FileHash -LiteralPath $OutputPath -Algorithm SHA256).Hash
    [pscustomobject]@{
        BoardPath = (Resolve-Path -LiteralPath $BoardPath).Path
        BoardSize = "$($board.Width)x$($board.Height)"
        Slot = ('{0:D2}' -f $Slot)
        Crop = "$left,$top,$($rect.Width),$($rect.Height)"
        OutputPath = (Resolve-Path -LiteralPath $OutputPath).Path
        SHA256 = $hash
    } | Format-List
}
finally {
    $board.Dispose()
}
