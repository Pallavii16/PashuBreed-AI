$projectPython = Join-Path $PSScriptRoot ".venv\Scripts\python.exe"

Set-Location $PSScriptRoot

Remove-Item Env:DATABASE_URL, Env:AUTH_DB_PATH -ErrorAction SilentlyContinue
$env:AUTH_SECURE_COOKIE = "0"
$env:PYTHONPATH = "backend"

& $projectPython -m uvicorn app.main:app --app-dir backend --host 127.0.0.1 --port 7860