variable "bucket_name" {
  type        = string
  description = "The globally unique name of the S3 bucket."
}

variable "environment" {
  type        = string
  description = "The target deployment environment (e.g., dev, prod)."
}

variable "versioning_enabled" {
  type        = bool
  default     = false
  description = "Toggle to enable bucket versioning."
}

variable "force_destroy" {
  type        = bool
  default     = false
  description = "Allows deleting objects inside bucket when destroying the bucket."
}