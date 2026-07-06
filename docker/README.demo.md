# PetStore Demo Compose

This compose file runs the legacy Java PetStore and the migrated .NET/Angular
PetStore locally. The migrated API does not apply migrations automatically on
startup; run the migrator explicitly when the SQL volume is new or migrations
changed.

## Start Infrastructure

```sh
docker compose -f docker-compose.demo.yml up --build -d petstore-legacy petstore-sql
```

## Apply Migrated PetStore Migrations

```sh
docker compose -f docker-compose.demo.yml run --rm petstore-migrator
```

## Start Migrated PetStore

```sh
docker compose -f docker-compose.demo.yml up --build -d petstore-new-api petstore-new-ui
```

## Legacy Demo Data

Open these once after a fresh legacy container/volume:

```text
http://localhost:8081/petstore/Populate
http://localhost:8081/supplier/Populate
```

## Local URLs

```text
Legacy store:    http://localhost:8081/petstore
Legacy admin:    http://localhost:8081/admin
Legacy supplier: http://localhost:8081/supplier
Payara admin:    http://localhost:4849

New UI:          http://localhost:4201/catalog
New API:         http://localhost:5103/api/catalog/categories
SQL Server:      localhost,14333
```

## Demo Users

```text
j2ee / j2ee
admin / admin
supplier / supplier
```
