# run_tests.ps1
param(
    [switch]$All,
    [string]$Folder,
    [string]$File
)

$BUILD_DIR = "build"
$TEST_DIR = "test"

function Run-Test {
    param($TestPath)
    
    Write-Host "Running: $TestPath" -ForegroundColor Yellow
    java -cp $BUILD_DIR\java com.craftinginterpreters.lox.Lox $TestPath 2>&1 | Out-Null
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  [PASS]" -ForegroundColor Green
        return 1
    } else {
        Write-Host "  [FAIL]" -ForegroundColor Red
        return 0
    }
}

if ($All) {
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "Running ALL tests" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    
    $passed = 0
    $failed = 0
    $total = 0
    
    Get-ChildItem -Path $TEST_DIR -Recurse -Filter *.lox | ForEach-Object {
        $total++
        $result = Run-Test $_.FullName
        if ($result -eq 1) { $passed++ } else { $failed++ }
    }
    
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "Results: $passed passed, $failed failed (Total: $total)" -ForegroundColor White
    Write-Host "========================================" -ForegroundColor Cyan
}
elseif ($Folder) {
    $folderPath = Join-Path $TEST_DIR $Folder
    if (-not (Test-Path $folderPath)) {
        Write-Host "Folder not found: $folderPath" -ForegroundColor Red
        exit 1
    }
    
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "Running tests in: $Folder" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    
    $passed = 0
    $failed = 0
    $total = 0
    
    Get-ChildItem -Path $folderPath -Filter *.lox | ForEach-Object {
        $total++
        $result = Run-Test $_.FullName
        if ($result -eq 1) { $passed++ } else { $failed++ }
    }
    
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "Results: $passed passed, $failed failed (Total: $total)" -ForegroundColor White
    Write-Host "========================================" -ForegroundColor Cyan
}
elseif ($File) {
    Run-Test $File
}
else {
    Write-Host "Usage: .\run_tests.ps1 [-All] [-Folder <name>] [-File <path>]" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Examples:" -ForegroundColor White
    Write-Host "  .\run_tests.ps1 -All                    # Run all tests"
    Write-Host "  .\run_tests.ps1 -Folder variable        # Run tests in variable folder"
    Write-Host "  .\run_tests.ps1 -Folder if              # Run tests in if folder"
    Write-Host "  .\run_tests.ps1 -File test\empty_file.lox  # Run single test"
}