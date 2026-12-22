# Terraform: módulo de Azure Kubernetes Service (AKS)

Módulo reutilizable para crear un clúster AKS con valores seguros por defecto, más un ejemplo completo con red.

## Qué incluye el módulo

- **Identidad y acceso:** RBAC de Azure con Microsoft Entra ID, cuentas locales deshabilitadas y grupos administradores configurables.
- **Workload Identity:** emisor OIDC habilitado para que los pods se autentiquen sin secretos.
- **Red:** Azure CNI con Calico como política de red.
- **Alta disponibilidad:** pool de sistema con autoescalado y zonas de disponibilidad, y pools de usuario opcionales.
- **Operación:** actualizaciones automáticas de parches, rangos IP autorizados para el API server y Container Insights opcional.

## Uso

```hcl
module "aks" {
  source = "github.com/MateoLealSandoval/terraform-azure-aks//modules/aks?ref=v0.1.0"

  name                = "aks-demo"
  location            = "eastus2"
  resource_group_name = azurerm_resource_group.this.name
  subnet_id           = azurerm_subnet.nodes.id

  admin_group_object_ids = ["<id-del-grupo-admin>"]
  authorized_ip_ranges   = ["203.0.113.0/24"]
}
```

Hay un ejemplo completo en [`examples/basico`](examples/basico).

## Variables principales

| Variable | Descripción | Predeterminado |
|---|---|---|
| `name`, `location`, `resource_group_name` | Datos básicos del clúster | requeridas |
| `subnet_id` | Subred de los nodos | requerida |
| `system_node_pool` | Tamaño, escalado y zonas del pool de sistema | 2 a 4 nodos, 3 zonas |
| `user_node_pools` | Mapa de pools de usuario | `{}` |
| `admin_group_object_ids` | Grupos administradores | `[]` |
| `authorized_ip_ranges` | IPs permitidas al API server | `[]` (sin restricción) |
| `log_analytics_workspace_id` | Habilita Container Insights | `null` |

## Validación

El workflow `validate.yml` ejecuta `terraform fmt -check` y `terraform validate` en cada pull request.

## Estado y límites

- Está escrito para el proveedor `azurerm ~> 3.100`. Antes de usarlo en producción, ejecuta `terraform plan` en tu suscripción y ajusta tamaños, red y región.
- Es una base de aprendizaje y portafolio; no incluye el estado remoto, ni Key Vault, ni el registro de contenedores.
