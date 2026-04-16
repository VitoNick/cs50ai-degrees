Write-Host "Checking for Python 3.12..."

py -3.12 --version *> $null
if (-not $?) {
    Write-Error "Python 3.12 not found. Install it first, then re-run this script."
    exit 1
}

if (!(Test-Path ".\.venv")) {
    Write-Host "Creating virtual environment with Python 3.12..."
    py -3.12 -m venv .venv
}
else {
    Write-Host ".venv already exists. Reusing it."
}

Write-Host "Activating virtual environment..."
& .\.venv\Scripts\Activate.ps1

Write-Host "Upgrading pip..."
python -m pip install --upgrade pip

Write-Host "Installing requirements.txt..."
pip install -r requirements.txt

if (Test-Path ".\requirements-dev.txt") {
    Write-Host "Installing requirements-dev.txt..."
    pip install -r requirements-dev.txt
}

Write-Host ""
Write-Host "Setup complete."
python --version
Get-Command python | Select-Object -ExpandProperty Source