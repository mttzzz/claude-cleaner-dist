# claude-cleaner for Windows, one command in PowerShell:
#
#   irm https://raw.githubusercontent.com/mttzzz/claude-cleaner-dist/main/win.ps1 | iex
#
# Downloads the build to %TEMP%, starts it as administrator in its own window
# (Windows asks once) and deletes it when that window closes. A file
# downloaded this way carries no "from the internet" mark, so SmartScreen does
# not stop the unsigned exe. Wrapped in a script block: `iex` runs in the
# user's session, and nothing here should stay behind in it.
& {
  $ErrorActionPreference = 'Stop'
  $ProgressPreference = 'SilentlyContinue' # the progress bar makes Invoke-WebRequest crawl in Windows PowerShell 5
  [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
  $exe = Join-Path $env:TEMP 'claude-cleaner.exe'
  Write-Host 'Скачиваю claude-cleaner...'
  Invoke-WebRequest -UseBasicParsing -OutFile $exe `
    -Uri 'https://github.com/mttzzz/claude-cleaner-dist/releases/latest/download/claude-cleaner-windows-amd64.exe'
  Write-Host 'Запускаю. Windows спросит разрешение — нажмите «Да».'
  try {
    Start-Process -FilePath $exe -Verb RunAs -Wait
  } catch {
    Write-Host 'Без прав администратора Claude не удалить. Запустите команду снова и нажмите «Да».'
  }
  Remove-Item $exe -Force -ErrorAction SilentlyContinue
}
