**The README is split into 2 parts. The first is the general usage to connect and provision a VM in vCD via terraform. The second is the explanation of the terraform scripts used to realize the diagram sent by Mr Mike.**

# First Section

---

This README is a guide of using terraform to do provisioning in vCloud Director. The documentation here is using the [official documentation of terraform](https://registry.terraform.io/providers/vmware/vcd/latest/docs) as its reference.

1. Connecting to vCD via terraform

- via password:

```
# Configure the VMware Cloud Director Provider
provider "vcd" {
  user                 = var.vcd_user
  password             = var.vcd_pass
  auth_type            = "integrated"
  org                  = var.vcd_org
  vdc                  = var.vcd_vdc
  url                  = var.vcd_url
  max_retry_timeout    = var.vcd_max_retry_timeout
  allow_unverified_ssl = var.vcd_allow_unverified_ssl
}
```

- via bearer token:

```
provider "vcd" {
  user                 = "none"
  password             = "none"
  auth_type            = "token"
  token                = var.token
  sysorg               = "System"
  org                  = var.vcd_org # Default for resources
  vdc                  = var.vcd_vdc # Default for resources
  url                  = var.vcd_url
  max_retry_timeout    = var.vcd_max_retry_timeout
  allow_unverified_ssl = var.vcd_allow_unverified_ssl
}
```

- via API Token:

```
provider "vcd" {
  user                 = "none"
  password             = "none"
  auth_type            = "api_token"
  api_token            = var.api_token
  sysorg               = "System"
  org                  = var.vcd_org # Default for resources
  vdc                  = var.vcd_vdc # Default for resources
  url                  = var.vcd_url
  max_retry_timeout    = var.vcd_max_retry_timeout
  allow_unverified_ssl = var.vcd_allow_unverified_ssl
}
```

2. Provisioning

Different from AWS which uses the `instance_type` block, vCloud uses `vcd_vm` block to provision a VM. In this example, the VM data is extracted from existing templates which are accessible in the catalog.

```
data "vcd_catalog_vapp_template" "photon-hw11" {
  org        = "test"  # Your organization
  catalog_id = "your-catalog-id"  # Directly specify the catalog ID if known
  name       = "photon-hw11"
}

resource "vcd_vm" "TestVm" {
  name = "TestVm"

  vapp_template_id = data.vcd_catalog_vapp_template.photon-hw11.id
  cpus             = 2
  memory           = 2048

  network {
    name               = "net-datacloud-r"
    type               = "org"
    ip_allocation_mode = "POOL"
  }
}
```

---

# Second Section

---

This `provider.tf` files provide the credentials to authenticate to the vCD. The sensitive values are stored in `terraform.tfvars`

```
provider "vcd" {
  user                 = var.vcd_user
  password             = var.vcd_password
  org                  = var.vcd_org
  vdc                  = var.vcd_vdc
  url                  = var.vcd_url
  allow_unverified_ssl = var.vcd_allow_unverified_ssl
}
```

The main script is located in `main.tf`. This is the block to provision the first VM:

```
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

```

`vcd_vapp_vm`: This resource creates a virtual machine (VM) inside the "MMChat" vApp.

`vapp_name = "MMChat"`: Ties the VM to the "MMChat" vApp.

`name = "VM-MMChat-A"`: Specifies the name of the VM.

`catalog_name = "Catalog_Cloud7_New"`: Specifies the catalog where the VM template is stored.

`template_name = "Template Ubuntu 24 LVM"`: Specifies the template used to create the VM. In this case, it's a template for Ubuntu 24 with LVM (Logical Volume Management).

`memory = 4096`: Allocates 4 GB of memory to the VM.

`cpus = 4`: Allocates 4 CPUs to the VM.

`power_on = true`: Powers on the VM after it is created.

Networking:

`type = "org"`: The network type is "org", which means it will use an organization network.

`name = "Isolated_MMChat"`: The VM will be connected to the "Isolated_MMChat" network, which is created earlier in the vcd_vapp_org_network resource.

`ip_allocation_mode = "MANUAL"`: The IP address allocation mode is set to manual, meaning you must specify an IP address.

`ip = "172.20.21.100"`: The specific IP address to assign to the VM.

`depends_on = [vcd_vapp_org_network.vapp_network]`: Ensures that the VM is created only after the network is provisioned.
