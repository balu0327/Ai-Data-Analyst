# Starts the web app on http://127.0.0.1:8765 . Run start-model.ps1 first, in another window.
Set-Location $PSScriptRoot
& "$HOME\.venvs\ai-data-analyst\Scripts\python.exe" -m uvicorn app.main:app --host 127.0.0.1 --port 8765
