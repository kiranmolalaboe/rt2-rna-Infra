variable "infrastructure"{
type = object({
resource_group   = object ({

name              =    string
location          =    string
}

),
tags = object(
{
boe_az_release      = string
boe_budget_code     = string
boe_environment     = string
boe_project_doc_url   = string
boe_service_dl       =  string
boe_service_name         = string
boe_service_tier = string

}
)

}

)

}