param(
    [Parameter(Mandatory = $true)][string]$InputPath,
    [Parameter(Mandatory = $true)][string]$OutputPath
)

Add-Type -AssemblyName System.Drawing
$source = [System.Drawing.Bitmap]::FromFile($InputPath)
try {
    $edited = New-Object System.Drawing.Bitmap($source.Width, $source.Height)
    $graphics = [System.Drawing.Graphics]::FromImage($edited)
    try {
        $graphics.DrawImageUnscaled($source, 0, 0)

        # The precise GPS coordinates are the third annotation line in this
        # particular phone screenshot. Downsample and smooth just that line.
        $region = New-Object System.Drawing.Rectangle(34, 1552, 370, 56)
        $tiny = New-Object System.Drawing.Bitmap(6, 1, [System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
        $tinyGraphics = [System.Drawing.Graphics]::FromImage($tiny)
        try {
            $tinyGraphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $tinyGraphics.DrawImage($source, (New-Object System.Drawing.Rectangle(0, 0, 6, 1)), $region, [System.Drawing.GraphicsUnit]::Pixel)
        } finally {
            $tinyGraphics.Dispose()
        }
        try {
            $graphics.CompositingMode = [System.Drawing.Drawing2D.CompositingMode]::SourceCopy
            $graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $graphics.DrawImage($tiny, $region)
        } finally {
            $tiny.Dispose()
        }

        # Google's phone screenshot format requires a 9:16 frame. Keep the
        # shutter and bottom navigation visible while trimming the top only.
        $crop = New-Object System.Drawing.Rectangle(0, 287, 1079, 1918)
        $output = New-Object System.Drawing.Bitmap(1080, 1920)
        $outputGraphics = [System.Drawing.Graphics]::FromImage($output)
        try {
            $outputGraphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $outputGraphics.DrawImage($edited, (New-Object System.Drawing.Rectangle(0, 0, 1080, 1920)), $crop, [System.Drawing.GraphicsUnit]::Pixel)
            $output.Save($OutputPath, [System.Drawing.Imaging.ImageFormat]::Png)
        } finally {
            $outputGraphics.Dispose()
            $output.Dispose()
        }
    } finally {
        $graphics.Dispose()
        $edited.Dispose()
    }
} finally {
    $source.Dispose()
}
