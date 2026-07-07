terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "cloudops_lab" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_virtual_network" "cloudops_vnet" {
  name                = "vnet-cloudops-lab"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.cloudops_lab.location
  resource_group_name = azurerm_resource_group.cloudops_lab.name
}

resource "azurerm_subnet" "cloudops_subnet" {
  name                 = "subnet-cloudops-lab"
  resource_group_name  = azurerm_resource_group.cloudops_lab.name
  virtual_network_name = azurerm_virtual_network.cloudops_vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_network_security_group" "cloudops_nsg" {
  name                = "nsg-cloudops-lab"
  location            = azurerm_resource_group.cloudops_lab.location
  resource_group_name = azurerm_resource_group.cloudops_lab.name
}

resource "azurerm_subnet_network_security_group_association" "cloudops_nsg_assoc" {
  subnet_id                 = azurerm_subnet.cloudops_subnet.id
  network_security_group_id = azurerm_network_security_group.cloudops_nsg.id
}

resource "azurerm_public_ip" "cloudops_public_ip" {
  name                = "pip-cloudops-lab"
  location            = azurerm_resource_group.cloudops_lab.location
  resource_group_name = azurerm_resource_group.cloudops_lab.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_network_interface" "cloudops_nic" {
  name                = "nic-cloudops-lab"
  location            = azurerm_resource_group.cloudops_lab.location
  resource_group_name = azurerm_resource_group.cloudops_lab.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.cloudops_subnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.cloudops_public_ip.id
  }
}

resource "azurerm_windows_virtual_machine" "cloudops_vm" {
  name                = "win-cloudops01"
  resource_group_name = azurerm_resource_group.cloudops_lab.name
  location            = azurerm_resource_group.cloudops_lab.location
  size                = "Standard_D2s_v3"

  admin_username = var.admin_username
  admin_password = var.admin_password

  lifecycle {
    ignore_changes = [
      admin_password
    ]
  }

  network_interface_ids = [
    azurerm_network_interface.cloudops_nic.id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition"
    version   = "latest"
  }
}

resource "azurerm_network_security_rule" "allow_rdp" {
  name                        = "Allow-RDP"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.cloudops_lab.name
  network_security_group_name = azurerm_network_security_group.cloudops_nsg.name
}
