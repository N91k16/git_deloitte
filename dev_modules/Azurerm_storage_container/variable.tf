variable "containerc" { 
  type = map(object({
    name                  = string
    container_access_type = string
    stg1                  = string  # CORRECTED: Iska hona zaroori hai
  })) 
}

variable "passed_stg_ids" {
  type = map(string)
}