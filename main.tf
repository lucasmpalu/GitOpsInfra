

module "tasy-emr-prod" {

    source = "./modules"
    
    #Variables de proyecto en el entorno prod
    project_name = var.project_name
    environment  = var.environment

}