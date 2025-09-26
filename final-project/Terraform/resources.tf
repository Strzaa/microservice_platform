resource "proxmox_vm_qemu" "resources" {
  name = "master"
  vmid = "100"
  target_node = "proxmox"

  agent = 1

  clone = "ubuntu-microk8s"
  full_clone = true

  cores = 2
  sockets = 1
  cpu = "host"
  memory = 4096

  boot = "order=scsi0;net0;ide0"

  desc = "Terraform create VM nr 2"

  scsihw = "virtio-scsi-single"

  network {
    bridge = "vmbr0"
    model = "virtio"
  }

  disks {
    scsi {
        scsi0 {
           disk {
                storage = "local-lvm"
                size = "20G"
           } 
        }
    }
    ide {
        ide0 {
           cloudinit {
                storage = "local-lvm"
           } 
        }
    }
  }

  serial {
    id = 0
  }

  ciupgrade = true

  sshkeys = <<EOF
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCqM/6S3sQfH/E3LSXJkmTV4hbnh+QdvIvKpA0V9Bo5nu1NqInXnT/vFiFnyzkczlzV0NxQNRHbf689RSnvW4yGMlIgrBPY1Enk/M0C/c594yujW3S6L0NUFUjTLLQz42aP/eOrXmguHowLrGXGYPwjE5ZYbyr12MnW5zcekE6zTkqy6GQbw58SszWW+UIYoabnT/qD/GNpKAWGDAG+yv3T/J4wNGRrRxNeY9RKZct8pUaELiRz2rovAyh+l4l1/ei8LE9D4L2HfjtPIT4UA7h4V/EClsV5eKsRLxb1ovsyTrfLi3j0WkI3xP2Z5JYUR+ikZx+J+m/SjEvDUa/NAQfs1GN1ukDFUO/0p/R2UPxH3UCdDp8WytTKenei2xYvB+LFGBGnvZWoyNTY6y9JqI1cNwutVn9dsfw0Ec6HL5QOc/R8senG8zJpTtjYZkGZxW0Rgq7dfslRQ3gY2LhmG/IV55220LC+S7VGFOrL/GxxliNlBhBppbVm1AbyhqxzPOA0XakLdNVMQd3CqgJFHY27x+A04JQYuxz1JoNVw2txdfwP+V8LCKRfoeRPC7hK8l5gpnFLb3bl48XlqrMQ8xQYC3ujQeRxxhhFwKYVd9KjQL4/uB979HUODpHtHSFxF9RKVzuY6Cv8NiGPgHT5eQ+uk8Nps3ltoEjJsK8i0SzTvQ== strzaa@o2.pl
EOF

  ipconfig0 = "ip=dhcp"
}

