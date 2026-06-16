output "resource_group_name" {
  value = azurerm_resource_group.cloudops_lab.name
}

output "vm_public_ip" {
  value = azurerm_public_ip.cloudops_public_ip.ip_address
}

output "vm_name" {
  value = azurerm_windows_virtual_machine.cloudops_vm.name
}