# Práctica 16 — Entrega continua

## Flujo

El workflow `.github/workflows/deploy.yml` se dispara al confirmar cambios en `main`.
Obtiene el código, ejecuta pruebas, construye la imagen desde `practica10_contenedor`,
la etiqueta con el SHA del commit, la publica en ECR y actualiza la task definition y
el servicio ECS. El endpoint `/health` muestra el SHA desplegado en `release`.

El servicio actual es `P11-LaCostena-Reportes`, en el clúster `P11-LaCostena-Cluster`.
La consola muestra la task definition revisión 2, el contenedor `reportes`, la imagen
`p10-la-costena-app:v1.0.0` y 0 tareas activas.

## Credenciales y despliegue protegido

El workflow no guarda llaves AWS. Usa OIDC para pedir credenciales temporales. Los
archivos `iam/oidc-trust-policy.json` y `iam/deploy-role-policy.json` limitan la
relación de confianza a este repositorio y `refs/heads/main`, y restringen los permisos
al ECR, task definition, servicio ECS y roles de tarea de este proyecto.

Para habilitar el despliegue automático, configurar esta variable de repositorio:

- `AWS_DEPLOY_ROLE_ARN`: ARN del rol OIDC definido por las políticas de `iam/`.
El job de despliegue permanecerá omitido hasta que exista `AWS_DEPLOY_ROLE_ARN`.
Cuando se habilite, pedirá al servicio ECS mantener una tarea (desired count 1) para que
la aplicación quede accesible. La consola hoy muestra 0 tareas activas; Fargate genera
cargos mientras una tarea permanezca encendida. Después de verificar `/health`, detener
la tarea desde ECS para volver a desired count 0 si no se desea mantenerla activa.

El nombre del repositorio ECR, clúster, servicio, task definition y contenedor ya está
fijado en el workflow con los valores observados en AWS: `p10-la-costena-app`,
`P11-LaCostena-Cluster`, `P11-LaCostena-Reportes`, `P11-LaCostena-Reportes` y `reportes`.

## Pruebas y camino de falla

`practica10_contenedor/test_app.py` comprueba `/health`, el registro demo y el manejo de
un `limit` inválido. Para probar el bloqueo en GitHub Actions, lanzar manualmente
**Entrega continua** con `simulate_test_failure=true`. La prueba falla de forma
controlada y el trabajo `deploy` queda omitido. Con `false`, las pruebas pasan y el
despliegue queda habilitado cuando las variables OIDC están configuradas.

## Evidencia pendiente

La suite automatizada y una falla controlada ya se ejecutaron localmente. Aún faltan
capturas de una ejecución de GitHub Actions, la respuesta de `/health` en producción,
una ejecución negativa en Actions, la configuración OIDC sin llaves y la duración
observada de la ejecución completa. No se reportan como evidencia de Actions ni se
estiman datos que aún no se hayan medido.
