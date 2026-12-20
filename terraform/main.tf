locals {
  base_vms = {
    "db" = {
      vm_id     = 201
      ip        = "10.254.0.201"
      cores     = 2
      memory_mb = 4096
      disk_size = 20
    }
  }

  core_vms = {
    "aether" = {
      vm_id     = 203
      ip        = "10.254.0.203"
      cores     = 8
      memory_mb = 16384
      disk_size = 40
    }
    "open5gs" = {
      vm_id     = 204
      ip        = "10.254.0.204"
      cores     = 8
      memory_mb = 16384
      disk_size = 40
    }
  }

  selected_core = {
    for name, spec in local.core_vms : name => spec
    if name == var.target_core
  }

  selected_vms = merge(local.base_vms, local.selected_core)
}

resource "proxmox_virtual_environment_vm" "vms" {
  for_each = local.selected_vms

  name      = each.key
  node_name = "pve"
  vm_id     = each.value.vm_id

  stop_on_destroy = true

  clone {
    vm_id = 9000
  }

  cpu {
    cores = each.value.cores
    type  = "host"
  }

  memory {
    dedicated = each.value.memory_mb
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = each.value.disk_size
  }

  network_device {
    bridge = "vmbr1"
  }

  agent {
    enabled = true
    timeout = "5m"
  }

  initialization {
    upgrade = false

    ip_config {
      ipv4 {
        address = "${each.value.ip}/24"
        gateway = "10.254.0.1"
      }
    }

    dns {
      servers = ["9.9.9.9", "1.1.1.1", "8.8.8.8"]
    }

    user_account {
      username = "ubuntu"
      keys     = [for key in var.ssh_public_keys : trimspace(key)]
    }
  }
}

output "vms" {
  value = {
    for name, vm in proxmox_virtual_environment_vm.vms : name => {
      vm_id = vm.vm_id
      ip    = vm.initialization[0].ip_config[0].ipv4[0].address
    }
  }
}
