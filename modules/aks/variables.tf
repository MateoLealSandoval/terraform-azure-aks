variable "name" {
  description = "Nombre del clúster AKS."
  type        = string
}

variable "location" {
  description = "Región de Azure."
  type        = string
}

variable "resource_group_name" {
  description = "Grupo de recursos donde se crea el clúster."
  type        = string
}

variable "kubernetes_version" {
  description = "Versión de Kubernetes. Null usa la predeterminada de Azure."
  type        = string
  default     = null
}

variable "subnet_id" {
  description = "Subred para los nodos (red CNI)."
  type        = string
}

variable "system_node_pool" {
  description = "Pool de nodos del sistema."
  type = object({
    vm_size   = string
    min_count = number
    max_count = number
    zones     = list(string)
  })
  default = {
    vm_size   = "Standard_D2s_v5"
    min_count = 2
    max_count = 4
    zones     = ["1", "2", "3"]
  }

  validation {
    condition     = var.system_node_pool.min_count >= 1 && var.system_node_pool.max_count >= var.system_node_pool.min_count
    error_message = "min_count debe ser >= 1 y max_count >= min_count."
  }
}

variable "user_node_pools" {
  description = "Pools de nodos de usuario por nombre."
  type = map(object({
    vm_size   = string
    min_count = number
    max_count = number
    zones     = list(string)
    labels    = map(string)
  }))
  default = {}
}

variable "admin_group_object_ids" {
  description = "Grupos de Microsoft Entra ID con rol de administrador del clúster."
  type        = list(string)
  default     = []
}

variable "authorized_ip_ranges" {
  description = "Rangos IP autorizados para el API server. Vacío = sin restricción."
  type        = list(string)
  default     = []
}

variable "log_analytics_workspace_id" {
  description = "Workspace de Log Analytics para Container Insights. Null lo desactiva."
  type        = string
  default     = null
}

variable "tags" {
  description = "Etiquetas comunes."
  type        = map(string)
  default     = {}
}
