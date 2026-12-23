variable "vpc_id" {
  description = "ID of the VPC hosting the database"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for the RDS subnet group"
  type        = list(string)
}

variable "app_security_group_id" {
  description = "Security group ID for application workloads"
  type        = string
}

variable "management_security_group_id" {
  description = "Security group ID for the management instance"
  type        = string
}

variable "eks_cluster_security_group_id" {
  description = "Security group ID associated with the EKS cluster"
  type        = string
}

variable "engine_version" {
  description = "PostgreSQL engine version"
  type        = string
  default     = "15.14"
}

variable "instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "Allocated database storage in GiB"
  type        = number
  default     = 20
}

variable "multi_az" {
  description = "Enable Multi-AZ deployment"
  type        = bool
  default     = false
}

variable "skip_final_snapshot" {
  description = "Skip final snapshot when deleting the database"
  type        = bool
  default     = false
}

variable "backup_retention_period" {
  description = "Number of days to retain automated backups"
  type        = number
  default     = 7
}

variable "deletion_protection" {
  description = "Protect the database against deletion"
  type        = bool
  default     = true
}