# Big Data Lab 2

## Запуск с нуля

```powershell
cd c:\workplace\big_data_labs\big_data_lab2
docker compose down -v
docker compose up -d
```

`-v` сбрасывает том ClickHouse. Чтобы заново залить Postgres из CSV, удали папку `postgres\binary`, затем снова `docker compose up -d`.

3. Полный прогон джобы:

```powershell
powershell -ExecutionPolicy Bypass -File .\run-lab2.ps1
```

4. Проверка: DBeaver — Postgres `localhost:5433`, БД `lab2`, схема `snowflake`; ClickHouse отдельным подключением `localhost:8123`.

## Повторный прогон без полного сброса

```powershell
cd c:\workplace\big_data_labs\big_data_lab2
powershell -ExecutionPolicy Bypass -File .\run-lab2.ps1
```

(Скрипт сам поднимет compose, если контейнеры уже есть)
