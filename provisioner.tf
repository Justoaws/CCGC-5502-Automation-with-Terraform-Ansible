resource "terraform_data" "ansible_provisioning" {
  for_each = {
    vm1 = "9410-linux-vm1"
    vm2 = "9410-linux-vm2"
    vm3 = "9410-linux-vm3"
  }

  input = each.value

  triggers_replace = [
    for vm_name in sort(keys(module.vmlinux.linux_vm_ids)) :
    module.vmlinux.linux_vm_ids[vm_name]
  ]

  depends_on = [
    module.datadisk
  ]

  provisioner "local-exec" {
    command = <<-EOT
      set -euo pipefail

      if [ "${each.key}" = "vm1" ]; then
        echo "========== GENERATE ANSIBLE INVENTORY =========="

        cat > "${path.root}/ansible/inventory/hosts.ini" <<'INVENTORY'
      [linux]
      vm1 ansible_host=${module.vmlinux.linux_vm_public_ips_by_name["9410-linux-vm1"]}
      vm2 ansible_host=${module.vmlinux.linux_vm_public_ips_by_name["9410-linux-vm2"]}
      vm3 ansible_host=${module.vmlinux.linux_vm_public_ips_by_name["9410-linux-vm3"]}
      INVENTORY

        echo "========== RUN ANSIBLE PLAYBOOK ON ALL LINUX VMS =========="
        cd "${path.root}/ansible"
        ANSIBLE_CONFIG="${path.root}/ansible/ansible.cfg" \
          ansible-playbook HumberID-playbook.yml
      else
        echo "Ansible execution is handled by the vm1 terraform_data instance."
      fi
    EOT

    interpreter = ["/bin/bash", "-c"]
  }
}
