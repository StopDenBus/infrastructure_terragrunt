include "data" {
    path = find_in_parent_folders("data.hcl")
    merge_strategy = "deep"
}

include "root" {
  path = find_in_parent_folders("root.hcl")
  merge_strategy = "deep"
}

# Defaults (push token path, prometheus/loki urls) are set in the module and
# can be overridden here, e.g. alloy_additional_configuration for further logs.
terraform {
    source = "git@github.com:StopDenBus/infrastructure_terraform.git//applications/alloy?ref=main"
}
