#Requires -Version 5.1

$ErrorActionPreference = "Stop"
$Root = $PSScriptRoot
Set-Location $Root

Write-Host ""
Write-Host "[1/4] docker compose up -d" -ForegroundColor Cyan
docker compose up -d

Write-Host ""
Write-Host "[2/4] Waiting for PostgreSQL (mock_data = 10000 rows)..." -ForegroundColor Cyan
$ok = $false
for ($i = 0; $i -lt 120; $i++) {
    try {
        $raw = docker compose exec -T postgres psql -U user -d lab2 -tAc "SELECT count(*) FROM mock_data;" 2>$null
        if ($null -ne $raw) {
            $cnt = ($raw | Out-String).Trim()
            if ($cnt -eq "10000") {
                $ok = $true
                break
            }
        }
    } catch {
    }
    if (($i % 15) -eq 0 -and $i -gt 0) {
        Write-Host "  ... waiting ($i s)" -ForegroundColor DarkGray
    }
    Start-Sleep -Seconds 2
}
if (-not $ok) {
    Write-Host "Timeout. Check: docker compose logs postgres" -ForegroundColor Red
    Write-Host "First init can take 1-2 min. If stuck, delete folder postgres\binary and retry." -ForegroundColor Yellow
    exit 1
}
Write-Host "  mock_data: 10000 OK" -ForegroundColor Green

Write-Host ""
Write-Host "[3/4] Building JAR (Maven in Docker, cache volume lab2-m2)..." -ForegroundColor Cyan
docker volume create lab2-m2 2>$null | Out-Null
$appVol = Join-Path $Root "BigDataLab2Application"
docker run --rm -v "${appVol}:/app" -v lab2-m2:/root/.m2 -w /app maven:3.9-eclipse-temurin-17 mvn -DskipTests package
if ($LASTEXITCODE -ne 0) {
    Write-Host "Build failed. Retry (Maven Central sometimes drops download)." -ForegroundColor Yellow
    exit $LASTEXITCODE
}

Write-Host ""
Write-Host "[4/4] docker cp + spark-submit..." -ForegroundColor Cyan
$worker = docker compose ps spark-worker --status running --format '{{.Name}}' | Select-Object -First 1
if (-not $worker) {
    Write-Host "spark-worker container not running. Run: docker compose ps" -ForegroundColor Red
    exit 1
}
$jar = Join-Path $Root "BigDataLab2Application\target\bigdata-lab2-1.0-jar-with-dependencies.jar"
if (-not (Test-Path $jar)) {
    Write-Host "Missing file: $jar" -ForegroundColor Red
    exit 1
}
docker cp $jar "${worker}:/tmp/lab2.jar"
docker compose exec -T spark-worker /opt/spark/bin/spark-submit --class Lab2Application --master spark://spark-master:7077 /tmp/lab2.jar
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

Write-Host ""
Write-Host "Done: ToSnowflake + ToClickhouse finished." -ForegroundColor Green
Write-Host "Check: DBeaver -> Postgres localhost:5433, ClickHouse localhost:8123" -ForegroundColor DarkGray
