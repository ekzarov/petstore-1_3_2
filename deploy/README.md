# PetStore demo deployment

PetStore is deployed independently from XPlanner into `/opt/petstore`.
XPlanner compose files and source tree are not required.

## URL layout on legacy-transformation-demo.olsys.dev

```text
/petstore-new/  -> migrated Angular/.NET PetStore
/petstore/      -> legacy Java PetStore storefront
/admin/         -> legacy Java PetStore admin
/supplier/      -> legacy Java PetStore supplier inventory
```

The legacy Java app keeps its original root context paths because its pages use
absolute `/petstore`, `/admin`, and `/supplier` links.

## Deploy

```sh
bash deploy/update.sh
```

The script deploys the current branch to `/opt/petstore`, creates `.env` and
`docker-compose.override.yml` on first run, runs EF migrations explicitly, and
then starts the PetStore services.

The server nginx site must include the routes from
`deploy/nginx-petstore-routes.conf`.
