variable "rgc" {
  type        = map(object({
    name     = string
    location = string
  }))
  description = "The Resource Groups to be created"
}

