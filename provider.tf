# provider.tf

terraform {
  required_providers {
    vcd = {
      source  = "vmware/vcd"
      version = "~> 3.0.0"
    }
  }
}

provider "vcd" {
  user                 = var.vcd_user                                 
  password             = var.vcd_password                             
  org                  = "MMChat"                                   
  vdc                  = "MMChat"                                  
  url                  = "https://computeci1.idcloudonline.com/api"                                  
  allow_unverified_ssl = true                
}
