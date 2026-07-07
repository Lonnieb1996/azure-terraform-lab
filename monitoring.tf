resource "azurerm_log_analytics_workspace" "cloudops" {
  name                = "law-cloudops-lab"
  location            = azurerm_resource_group.cloudops_lab.location
  resource_group_name = azurerm_resource_group.cloudops_lab.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_monitor_data_collection_rule" "cloudops" {
  name                = "dcr-cloudops-lab"
  location            = azurerm_resource_group.cloudops_lab.location
  resource_group_name = azurerm_resource_group.cloudops_lab.name

  destinations {
    log_analytics {
      workspace_resource_id = azurerm_log_analytics_workspace.cloudops.id
      name                  = "law-destination"
    }
  }

  data_flow {
    streams      = ["Microsoft-Perf"]
    destinations = ["law-destination"]
  }

  data_sources {

    performance_counter {
      streams                       = ["Microsoft-Perf"]
      sampling_frequency_in_seconds = 60
      counter_specifiers = [
        "\\Processor(_Total)\\% Processor Time",
        "\\Memory\\Available MBytes"
      ]
      name = "perfCounters"
    }
  }
}

resource "azurerm_monitor_data_collection_rule_association" "cloudops" {
  name                    = "vm-dcr-association"
  target_resource_id      = azurerm_windows_virtual_machine.cloudops_vm.id
  data_collection_rule_id = azurerm_monitor_data_collection_rule.cloudops.id
}