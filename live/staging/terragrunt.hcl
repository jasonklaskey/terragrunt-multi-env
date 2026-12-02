include "root" {
  path = find_in_parent_folders("terragrunt.hcl")
}

terraform {
  source = "../../modules/app"
}

inputs = {
  env  = "staging"
  port = 8082
}
