param (
    [Parameter(Mandatory = $true)]
    [Alias("File", "f")]
    [string]$Path
)


$jasminPath = $env:JASMIN_JAR

Write-Host "`n================`nO lang compiler `nCompilot team `n================`n" -ForegroundColor DarkMagenta

if ([string]::IsNullOrWhiteSpace($jasminPath) -or -not (Test-Path -LiteralPath $jasminPath)) {
    Write-Warning "JASMIN_JAR environment variable or file is not found"
    $jasminPath = Read-Host "Please input jasmin.jar path"
    $jasminPath = $jasminPath.Trim('"').Trim("'")
    
    if (-not (Test-Path -LiteralPath $jasminPath)) {
        Write-Error "jasmin.jar is not found. Exiting..."
        exit 1
    }
}


$testPath = $Path.Trim('"').Trim("'")

if (-not (Test-Path -LiteralPath $testPath -PathType Leaf)) {
    Write-Error "File not found: $testPath. Exiting..."
    exit 1
}

if (Test-Path -LiteralPath "out") {
    Get-ChildItem -LiteralPath "out" -Force | Remove-Item -Recurse -Force
} else {
    New-Item -ItemType Directory -Path "out" | Out-Null
}


Write-Host "Compiling: $testPath..." -ForegroundColor Cyan
java -cp bin main.java.com.compiler.Main "$testPath"

# 5. Сборка .j файлов из out/ через Jasmin
$jFiles = @(Get-ChildItem -LiteralPath "out" -Filter "*.j")

if ($jFiles.Count -eq 0) {
    Write-Warning "No .j files found"
    exit 1
}

Write-Host "`nStarting Jasmin...`n" -ForegroundColor Cyan
$jasminArgs = @("-jar", $jasminPath, "-d", "out") + $jFiles.FullName
& java $jasminArgs


Write-Host "`nFile successfully compiled! Do you want to start? (Y/N): " -ForegroundColor Green -NoNewline
$startFlag = Read-Host

if ($startFlag -eq "y" -or $startFlag -eq "yes") {
    Write-Host "`nStarting program:" -ForegroundColor Green
    java -cp out Main
} else {
    exit 0
}