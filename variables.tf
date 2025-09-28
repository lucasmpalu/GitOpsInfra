##########################
# Variables Proyecto
##########################

variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
  default     = "tasy-emr"
}

variable "environment" {
  description = "El entorno (dev, staging, prod)"
  type        = string
}

##########################
# Variables Provider/AWS
##########################

variable "region" {
  description = "Región de AWS donde se desplegará la infraestructura"
  type        = string
  default     = "us-east-1"
}

##########################
# Variables VPC y Networking
##########################

variable "vpc_cidr" {
  description = "CIDR block para la VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Lista de zonas de disponibilidad para la VPC"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

variable "public_subnet_cidrs" {
  description = "Lista de CIDR blocks para las subredes públicas"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "private_subnet_cidrs" {
  description = "Lista de CIDR blocks para las subredes privadas"
  type        = list(string)
  default     = ["10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24"]
}

##########################
# Variables EKS Cluster
##########################

variable "eks_cluster_name" {
  description = "Nombre del cluster EKS"
  type        = string
  default     = "my-eks-cluster"
}

##########################
# Variables EKS Node Groups
##########################

variable "eks_node_group_name" {
  description = "Nombre del grupo de nodos EKS"
  type        = string
  default     = "my-eks-node-group"
}

variable "eks_node_instance_type" {
  description = "Tipo de instancia para los nodos EKS"
  type        = string
  default     = "t3.micro"
}

variable "eks_desired_capacity" {
  description = "Capacidad deseada para el grupo de nodos EKS"
  type        = number
  default     = 1
}

variable "eks_min_size" {
  description = "Tamaño mínimo para el grupo de nodos EKS"
  type        = number
  default     = 1
}

variable "eks_max_size" {
  description = "Tamaño máximo para el grupo de nodos EKS"
  type        = number
  default     = 3
}

##########################
# Variables Seguridad y Acceso
##########################

variable "key_pair_name" {
  description = "Nombre del par de claves para acceder a las instancias EC2"
  type        = string
  default     = "my-key-pair"
}

##########################
# Variables Cluster Autoscaler
##########################

variable "cluster_autoscaler_enabled" {
  description = "Habilitar el autoscaler del cluster"
  type        = bool
  default     = true
}

variable "cluster_autoscaler_min_size" {
  description = "Tamaño mínimo para el autoscaler del cluster"
  type        = number
  default     = 1
}

variable "cluster_autoscaler_max_size" {
  description = "Tamaño máximo para el autoscaler del cluster"
  type        = number
  default     = 3
}

