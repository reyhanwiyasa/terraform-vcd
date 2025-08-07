resource "vcd_vapp" "MMChat" {
  name = "MMChat"
}

resource "vcd_vapp_org_network" "vapp_network" {
  vapp_name         = vcd_vapp.MMChat.name
  org_network_name  = "Isolated_MMChat"
  depends_on = [vcd_vapp.MMChat]
}

resource "vcd_vapp_vm" "vm1" {
  vapp_name      = "MMChat"
  name           = "VM-MMChat-A"
  catalog_name   = "Catalog_Cloud7_New"
  template_name  = "Template Ubuntu 24 LVM"
  memory         = 4096
  cpus           = 4
  power_on       = true

  network {
    type               = "org"
    name               = "Isolated_MMChat"
    ip_allocation_mode = "MANUAL"
    ip                 = "172.20.21.100"
  }
depends_on = [vcd_vapp_org_network.vapp_network] 
}

resource "vcd_vapp_vm" "vm2" {
  vapp_name      = "MMChat"
  name           = "VM-MMChat-B"
  catalog_name   = "Catalog_Cloud7_New"
  template_name  = "Template Ubuntu 24 LVM"
  memory         = 4096
  cpus           = 4
  power_on       = true

  network {
    type               = "org"
    name               = "Isolated_MMChat"
    ip_allocation_mode = "MANUAL"
    ip                 = "172.20.21.101"
  }
depends_on = [vcd_vapp_org_network.vapp_network] 
}
