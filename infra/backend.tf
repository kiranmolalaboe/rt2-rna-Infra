terraform{
backend "azurerm" {
    resource_group_name  = "rg-rt2-rna-dev-tf-uks-001"
    storage_account_name = "strt2rnatfstate"
    container_name       = "tfstate"
    key                  = "rtsinfra.tfstate"

 }
}