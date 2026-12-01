param(
    [Parameter(Mandatory = $true)]
    [string]$FeatureSource
)

Add-Type -AssemblyName System.Drawing

$outputDir = Join-Path $PSScriptRoot '..\assets\store'
$outputDir = [System.IO.Path]::GetFullPath($outputDir)
New-Item -ItemType Directory -Path $outputDir -Force | Out-Null

$icon = [System.Drawing.Bitmap]::new(512, 512, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$graphics = [System.Drawing.Graphics]::FromImage($icon)
$graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$graphics.Clear([System.Drawing.Color]::FromArgb(23, 50, 77))
$graphics.ScaleTransform((512 / 108), (512 / 108))
$whitePen = [System.Drawing.Pen]::new([System.Drawing.Color]::White, 5)
$whitePen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$whitePen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$whitePen.LineJoin = [System.Drawing.Drawing2D.LineJoin]::Round
$graphics.DrawLines($whitePen, [System.Drawing.PointF[]]@(
    [System.Drawing.PointF]::new(43, 29), [System.Drawing.PointF]::new(31, 29), [System.Drawing.PointF]::new(31, 41)))
$graphics.DrawLines($whitePen, [System.Drawing.PointF[]]@(
    [System.Drawing.PointF]::new(65, 29), [System.Drawing.PointF]::new(77, 29), [System.Drawing.PointF]::new(77, 41)))
$graphics.DrawLines($whitePen, [System.Drawing.PointF[]]@(
    [System.Drawing.PointF]::new(31, 67), [System.Drawing.PointF]::new(31, 79), [System.Drawing.PointF]::new(43, 79)))
$graphics.DrawLines($whitePen, [System.Drawing.PointF[]]@(
    [System.Drawing.PointF]::new(77, 67), [System.Drawing.PointF]::new(77, 79), [System.Drawing.PointF]::new(65, 79)))
$checkPen = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(88, 224, 196), 6)
$checkPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$checkPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$checkPen.LineJoin = [System.Drawing.Drawing2D.LineJoin]::Round
$graphics.DrawLines($checkPen, [System.Drawing.PointF[]]@(
    [System.Drawing.PointF]::new(42, 54), [System.Drawing.PointF]::new(51, 63), [System.Drawing.PointF]::new(68, 44)))
$icon.Save((Join-Path $outputDir 'play-icon.png'), [System.Drawing.Imaging.ImageFormat]::Png)
$whitePen.Dispose()
$checkPen.Dispose()
$graphics.Dispose()
$icon.Dispose()

$source = [System.Drawing.Image]::FromFile([System.IO.Path]::GetFullPath($FeatureSource))
$feature = [System.Drawing.Bitmap]::new(1024, 500, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$featureGraphics = [System.Drawing.Graphics]::FromImage($feature)
$featureGraphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$featureGraphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
$featureGraphics.DrawImage($source, 0, 0, 1024, 500)
$feature.Save((Join-Path $outputDir 'feature-graphic.png'), [System.Drawing.Imaging.ImageFormat]::Png)
$featureGraphics.Dispose()
$feature.Dispose()
$source.Dispose()
