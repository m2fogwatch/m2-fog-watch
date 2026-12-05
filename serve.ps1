# Tiny local web server for M-2 Fog Watch (no Python or Node needed).
# Run:  powershell -ExecutionPolicy Bypass -File serve.ps1   then open http://localhost:8765
param([int]$Port = $(if ($env:PORT) { [int]$env:PORT } else { 8765 }))
$root = $PSScriptRoot
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$Port/")
$listener.Start()
Write-Host "Serving $root at http://localhost:$Port/"
$types = @{ ".html" = "text/html; charset=utf-8"; ".js" = "text/javascript"; ".css" = "text/css"; ".json" = "application/json"; ".png" = "image/png" }
while ($listener.IsListening) {
  $ctx = $listener.GetContext()
  $path = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath.TrimStart('/'))
  if ($path -eq "") { $path = "index.html" }
  # Live airport weather reports (METAR) for Islamabad (OPIS) and Lahore (OPLA).
  # Browsers cannot fetch these directly, so this server fetches them for the page.
  if ($path -eq "metar" -or $path -eq "metar.json") {
    try {
      $json = (Invoke-WebRequest "https://aviationweather.gov/api/data/metar?ids=OPIS,OPLA&format=json&hours=2" -UseBasicParsing -TimeoutSec 20).Content
      $bytes = [Text.Encoding]::UTF8.GetBytes($json)
      $ctx.Response.ContentType = "application/json"
      $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
    } catch { $ctx.Response.StatusCode = 502 }
    $ctx.Response.Close()
    continue
  }
  $file = Join-Path $root $path
  if ((Test-Path $file -PathType Leaf) -and ((Resolve-Path $file).Path.StartsWith($root))) {
    $bytes = [IO.File]::ReadAllBytes($file)
    $ext = [IO.Path]::GetExtension($file).ToLower()
    $ctx.Response.ContentType = if ($types.ContainsKey($ext)) { $types[$ext] } else { "application/octet-stream" }
    $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
  } else { $ctx.Response.StatusCode = 404 }
  $ctx.Response.Close()
}
