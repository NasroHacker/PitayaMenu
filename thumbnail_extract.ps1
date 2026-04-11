$pdfPath = "c:\Users\Nasro\pitaya_menu\assets\images\4416F51B-E964-4432-9F73-7754EA97C607 (1).pdf"
$outputPath = "c:\Users\Nasro\pitaya_menu\assets\images\pitaya_logo.jpg"
$cleanOutputPath = "c:\Users\Nasro\pitaya_menu\assets\images\pitaya_logo_clean.png"
$bytes = [System.IO.File]::ReadAllBytes($pdfPath)
$ascii = [System.Text.Encoding]::ASCII
$marker = $ascii.GetBytes("/Filter /DCTDecode")
$streamMarker = $ascii.GetBytes("stream")
$endMarker = $ascii.GetBytes("endstream")

function Find-Sequence($source, $pattern, $startIndex) {
  for ($i = $startIndex; $i -le $source.Length - $pattern.Length; $i++) {
    $found = $true
    for ($j = 0; $j -lt $pattern.Length; $j++) {
      if ($source[$i + $j] -ne $pattern[$j]) {
        $found = $false
        break
      }
    }
    if ($found) {
      return $i
    }
  }
  return -1
}

$markerIndex = Find-Sequence $bytes $marker 0
$streamIndex = Find-Sequence $bytes $streamMarker $markerIndex
$dataStart = $streamIndex + $streamMarker.Length
while ($bytes[$dataStart] -eq 13 -or $bytes[$dataStart] -eq 10) {
  $dataStart++
}
$endIndex = Find-Sequence $bytes $endMarker $dataStart
$dataEnd = $endIndex - 1
while ($bytes[$dataEnd] -eq 13 -or $bytes[$dataEnd] -eq 10) {
  $dataEnd--
}
$length = $dataEnd - $dataStart + 1
$jpegBytes = New-Object byte[] $length
[Array]::Copy($bytes, $dataStart, $jpegBytes, 0, $length)
[System.IO.File]::WriteAllBytes($outputPath, $jpegBytes)

Add-Type -AssemblyName System.Drawing
$source = [System.Drawing.Image]::FromFile($outputPath)
$target = New-Object System.Drawing.Bitmap($source.Width, $source.Height)
$graphics = [System.Drawing.Graphics]::FromImage($target)
$graphics.Clear([System.Drawing.Color]::Transparent)
$attributes = New-Object System.Drawing.Imaging.ImageAttributes
$attributes.SetColorKey(
  [System.Drawing.Color]::FromArgb(220, 220, 220),
  [System.Drawing.Color]::FromArgb(255, 255, 255)
)
$rect = New-Object System.Drawing.Rectangle(0, 0, $source.Width, $source.Height)
$graphics.DrawImage(
  $source,
  $rect,
  0,
  0,
  $source.Width,
  $source.Height,
  [System.Drawing.GraphicsUnit]::Pixel,
  $attributes
)
$target.Save($cleanOutputPath, [System.Drawing.Imaging.ImageFormat]::Png)
$graphics.Dispose()
$source.Dispose()
$target.Dispose()
