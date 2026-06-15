# Input variables keep the infrastructure reusable across environments.
variable "project_name" {
  description = "Logical project name used as a naming prefix."
  type        = string
  default     = "azure-devops-demo"
}

variable "resource_group_name" {
  description = "Azure Resource Group name."
  type        = string
  default     = "rg-azure-devops-demo"
}

variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "eastus"
}

variable "vnet_name" {
  description = "Virtual Network name."
  type        = string
  default     = "vnet-azure-devops-demo"
}

variable "vnet_address_space" {
  description = "Address space for the Virtual Network."
  type        = string
  default     = "10.10.0.0/16"
}

variable "subnet_name" {
  description = "Subnet name for AKS nodes."
  type        = string
  default     = "snet-aks"
}

variable "subnet_address_space" {
  description = "CIDR block for the AKS subnet."
  type        = string
  default     = "10.10.1.0/24"
}

variable "aks_cluster_name" {
  description = "AKS cluster name."
  type        = string
  default     = "aks-azure-devops-demo"
}

variable "aks_dns_prefix" {
  description = "DNS prefix for the AKS API server."
  type        = string
  default     = "aks-azure-devops-demo"
}

variable "kubernetes_version" {
  description = "Optional AKS Kubernetes version. Leave empty to use Azure defaults."
  type        = string
  default     = null
}

variable "node_count" {
  description = "Initial node count for the AKS system node pool."
  type        = number
  default     = 2
}

variable "node_vm_size" {
  description = "VM size for AKS nodes."
  type        = string
  default     = "Standard_DS2_v2"
}

variable "acr_name" {
  description = "Azure Container Registry name."
  type        = string
  default     = "acrazuredevopsdemo"
}

variable "acr_sku" {
  description = "Azure Container Registry SKU."
  type        = string
  default     = "Standard"

  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.acr_sku)
    error_message = "acr_sku must be one of Basic, Standard, or Premium."
  }
}

variable "key_vault_name" {
  description = "Azure Key Vault name."
  type        = string
  default     = "kv-azure-devops-demo"
}

variable "service_cidr" {
  description = "Service CIDR used by AKS."
  type        = string
  default     = "10.20.0.0/16"
}

variable "dns_service_ip" {
  description = "Cluster DNS service IP. Must fall within the service CIDR."
  type        = string
  default     = "10.20.0.10"
}

variable "docker_bridge_cidr" {
  description = "Docker bridge CIDR used by AKS."
  type        = string
  default     = "172.17.0.1/16"
}

variable "tags" {
  description = "Common resource tags."
  type        = map(string)
  default     = {}
}
