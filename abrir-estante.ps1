$ErrorActionPreference = 'Stop'
$folder = Split-Path -Parent $MyInvocation.MyCommand.Path
$url = 'http://localhost:8765/'
$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add($url)
try { $listener.Start() } catch { Start-Process $url; exit }
Start-Process $url
Write-Host 'Estante aberta em http://localhost:8765/ . Fecha esta janela para parar o servidor.'
while ($listener.IsListening) {
  $ctx = $listener.GetContext()
  $path = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath.TrimStart('/'))
  if ([string]::IsNullOrWhiteSpace($path)) { $path = 'index.html' }
  $full = Join-Path $folder $path
  if ((Test-Path -LiteralPath $full -PathType Leaf) -and ([IO.Path]::GetFullPath($full).StartsWith([IO.Path]::GetFullPath($folder), [StringComparison]::OrdinalIgnoreCase))) {
    $bytes = [IO.File]::ReadAllBytes($full)
    $ctx.Response.ContentType = if ($full.EndsWith('.html')) { 'text/html; charset=utf-8' } elseif ($full.EndsWith('.json')) { 'application/json' } else { 'application/octet-stream' }
    $ctx.Response.ContentLength64 = $bytes.Length
    $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
  } else { $ctx.Response.StatusCode = 404 }
  $ctx.Response.Close()
}
