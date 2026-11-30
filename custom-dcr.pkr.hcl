packer {
  required_plugins {
    qemu = {
      version = ">= 1.1.8"
      source  = "github.com/hashicorp/qemu"
    }
  }
}

locals {
  qemu_conf = {
    disk_image = true # Pour indiquer qu'on part d'une .qcow2 et pas d'un .iso
    cpus   = 16
    memory = 24576 # (24Go)

    headless = true

    # Conf cloud init qui sert juste pour créer un user utilisé par packer pendant le build
    cd_label = "cidata"
    cd_files = ["cloud-init/user-data", "cloud-init/meta-data"]
    ssh_username = "packer"
    ssh_password = "PackerTempPassword123!"

    shutdown_command = "sudo -n bash /usr/local/sbin/packer-cleanup.sh"
  }
}

source "qemu" "standard-dcr" {
  iso_url          = "file://${path.cwd}/image.qcow2"
  iso_checksum     = "sha256:879cff95dd4c50083b69166479dbaa557f5365adbbde7b52af8bff2e2552c4f2"
  disk_size        = "20G"
  disk_image       = local.qemu_conf.disk_image
  headless         = local.qemu_conf.headless
  cpus             = local.qemu_conf.cpus
  memory           = local.qemu_conf.memory
  cd_label         = local.qemu_conf.cd_label
  cd_files         = local.qemu_conf.cd_files
  ssh_username     = local.qemu_conf.ssh_username
  ssh_password     = local.qemu_conf.ssh_password
  shutdown_command = local.qemu_conf.shutdown_command
}
source "qemu" "gpu-dcr" {
  iso_url          = "file://${path.cwd}/image-gpu.qcow2"
  iso_checksum     = "sha256:a97569154fc1d0944ff494c14acd86d3bf448ebbbde5eb2eb1f3f5bc26344f47"
  disk_size        = "100G"
  disk_image       = local.qemu_conf.disk_image
  headless         = local.qemu_conf.headless
  cpus             = local.qemu_conf.cpus
  memory           = local.qemu_conf.memory
  cd_label         = local.qemu_conf.cd_label
  cd_files         = local.qemu_conf.cd_files
  ssh_username     = local.qemu_conf.ssh_username
  ssh_password     = local.qemu_conf.ssh_password
  shutdown_command = local.qemu_conf.shutdown_command
}

build {
  sources = [
    "source.qemu.standard-dcr",
    "source.qemu.gpu-dcr"
  ]

  provisioner "shell" {
    inline = ["mkdir -p /tmp/pack"]
  }

  provisioner "file" {
    source      = "provision/"
    destination = "/tmp/pack"
  }

  provisioner "shell" {
    execute_command = "sudo -S bash '{{ .Path }}'"
    script          = "build-scripts/provision.sh"
  }

  provisioner "file" {
    only        = ["qemu.gpu-dcr"]
    source      = "client_configuration_token.tok"
    destination = "/tmp/client_configuration_token.tok"
  }

  provisioner "file" {
    only        = ["qemu.gpu-dcr"]
    source      = "NVIDIA-Linux-grid.run"
    destination = "/tmp/nvidia-driver.run"
  }

  provisioner "shell" {
    only            = ["qemu.gpu-dcr"]
    execute_command = "sudo -S bash '{{ .Path }}'"
    script          = "build-scripts/nvidia.sh"
  }
}
