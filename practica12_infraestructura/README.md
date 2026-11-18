# Práctica 12 — Infraestructura como código

## Alcance

Terraform declara una VPC nueva y aislada con dos subredes privadas en `us-east-1a` y `us-east-1c`. No conecta con la red o el balanceador existentes y no incluye EC2, RDS, buckets, gateways de salida ni datos. El alcance evita tocar recursos de prácticas anteriores y es adecuado para destruir y recrear sin afectar datos del proyecto.

## Requisitos

- Terraform CLI 1.6 o posterior.
- AWS CLI configurada con un perfil autorizado para crear VPC y subredes en la cuenta del proyecto. Si usan IAM Identity Center, autentíquense con el perfil SSO aprobado por el equipo.
- No escriban claves en archivos `.tf`, variables del repositorio ni capturas.

## Ejecución

Desde esta carpeta, en PowerShell:

```powershell
terraform init
terraform fmt -check
terraform validate
terraform plan
```

Lean el plan. Para la primera aplicación debe proponer crear 3 recursos administrados por Terraform: 1 VPC y 2 subredes. Si aparece un recurso que no esperaban destruir o reemplazar, no apliquen; deténganse y revisen el workspace y las variables.

```powershell
terraform apply
```

Escriban `yes` cuando el plan final sea correcto. Guarden una captura del plan y de la salida de `apply`, y verifiquen los nombres y la VPC en la consola de VPC de AWS.

## Evidencia de idempotencia

Sin editar la configuración ni cambiar de directorio o perfil:

```powershell
terraform plan
```

La segunda ejecución debe terminar sin acciones pendientes (`No changes`). Guarden la captura completa.

## Cambio de etiqueta

El cambio conserva los mismos recursos y solo actualiza etiquetas. Primero revisen que el plan indique actualizaciones en sitio (`~`) y no reemplazos (`-/+`):

```powershell
terraform plan -var="tag_revision=revision-2"
terraform apply -var="tag_revision=revision-2"
```

Guarden la salida y comprueben `Revision=revision-2` en la consola.

## Destruir y recrear

Antes de destruir, confirmen que el estado corresponde a este directorio y que muestra únicamente la VPC `LaCostena-Reportes-p12-vpc` y sus dos subredes. No ejecuten estos comandos con el estado de otro proyecto. Midan ambos intervalos con cronómetro o con `Measure-Command`; anoten inicio y fin.

```powershell
terraform plan -destroy
terraform destroy
terraform plan
terraform apply -var="tag_revision=revision-2"
```

En `destroy`, revisen que Terraform liste solo los tres recursos administrados por esta práctica y confirmen interactivamente. Después de la recreación, comparen VPC y subredes con las etiquetas y CIDR declarados. Registren los tiempos observados, no estimados.

## Estado y control de versiones

El estado local puede contener información sensible y no se versiona. Este directorio excluye `terraform.tfstate`, respaldos, caché, planes y archivos locales de variables. Antes de confirmar cambios, revisen:

```powershell
git status --short --ignored P12_Infraestructura
git check-ignore -v P12_Infraestructura/terraform.tfstate
```

Versionen únicamente los `.tf`, `.gitignore` y `README.md`. No suban la carpeta `.terraform`, archivos `*.tfstate`, `*.tfplan`, `terraform.tfvars`, credenciales ni capturas con datos de cuenta.
