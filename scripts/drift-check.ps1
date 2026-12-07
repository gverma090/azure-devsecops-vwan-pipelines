param(
    [string]$Environment = "prod"
)

Write-Host "Running Terraform drift detection for environment: $Environment" -ForegroundColor Cyan
terraform plan -detailed-exitcode -no-color
if ($LASTEXITCODE -eq 2) {
    Write-Warning "Drift detected in $Environment!"
    exit 2
} elseif ($LASTEXITCODE -eq 0) {
    Write-Host "No drift detected in $Environment." -ForegroundColor Green
}
