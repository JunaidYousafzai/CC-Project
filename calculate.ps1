# Scientific Calculator Runner
param(
    [Parameter(Mandatory=$false)]
    [string]$Expression
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Scientific Calculator" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

if (-not $Expression) {
    Write-Host "Usage: .\calculate.ps1 'expression'" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Examples:" -ForegroundColor Green
    Write-Host "  .\calculate.ps1 '3 + 4 * 2'"
    Write-Host "  .\calculate.ps1 'sin(0.5)'"
    Write-Host "  .\calculate.ps1 'pow(2, 10)'"
    Write-Host "  .\calculate.ps1 '(5 + 3) * 2'"
    Write-Host "  .\calculate.ps1 'cos(0)'"
    Write-Host ""
    exit 1
}

# Run the calculator
$Expression | java -cp "src;lib/cup.jar" Main
