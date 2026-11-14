terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.90.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# -------------------------------------------------------------------------------------------------
# Modular Azure Policy Initiatives for Zero Trust Governance
# -------------------------------------------------------------------------------------------------
module "policy_initiatives" {
  source = "./modules/azure-policy-initiatives"

  subscription_ids = var.target_subscription_ids
}

# -------------------------------------------------------------------------------------------------
# Modular Entra ID Privileged Identity Management (PIM) using for_each
# -------------------------------------------------------------------------------------------------
module "entra_pim" {
  source = "./modules/entra-pim"

  eligible_roles = var.pim_eligible_roles
}
