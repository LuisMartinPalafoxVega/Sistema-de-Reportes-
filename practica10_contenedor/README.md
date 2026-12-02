# Práctica 10: aplicación de reportes en contenedor

La aplicación Flask expone `GET /reportes` y `GET /health`. En modo productivo consulta
la tabla DynamoDB `ReportesColoniasP07`; `DEMO_MODE=true` devuelve un registro de
demostración sin llamar a AWS. `/health` muestra el SHA cargado en `RELEASE_VERSION`.

## Imagen

El `Dockerfile` usa `python:3.12-slim`, instala dependencias antes de copiar el código,
ejecuta Gunicorn en el puerto 8080 y cambia a un usuario sin privilegios. El archivo
`.dockerignore` excluye credenciales, `.env`, dependencias locales, repositorios Git y
evidencias.

## Variables de entorno

| Variable | Requerida | Uso |
| --- | --- | --- |
| `TABLE_NAME` | No | Tabla DynamoDB; predeterminada `ReportesColoniasP07`. |
| `AWS_REGION` | No | Región AWS; predeterminada `us-east-1`. |
| `DEMO_MODE` | No | `true` habilita el registro demo; `false` consulta DynamoDB. |
| `RELEASE_VERSION` | No | SHA desplegado, visible en `GET /health`. |
| `PORT` | No | Puerto HTTP interno; predeterminado `8080`. |

El workflow usa el rol de tarea de ECS para acceder a DynamoDB. No incluye llaves AWS en
la imagen ni en el repositorio.
