include "root" {
    path = find_in_parent_folders("root.hcl")
    merge_strategy = "deep"
}

inputs = {
    vault_address         = "https://vault.gusek.info"
    codeberg_secret_mount = "secrets"
    codeberg_secret_name  = "codeberg"
    codeberg_secret_key   = "terraform_token"

    repositories = {
        dnstool = {
            default_merge_style = "fast-forward-only"

            branch_protection = {
                enabled                = true
                allow_push             = false
                require_signed_commits = true
                status_check_contexts  = ["Release / test (pull_request)"]
            }

            collaborators = {
                renovate-bot-malefitz = "write"
            }
        }
        samba = {
            has_releases                      = false
            has_packages                      = false
            default_merge_style               = "fast-forward-only"

            branch_protection = {
                enabled                = true
                allow_push             = false
                require_signed_commits = true
            }

            collaborators = {
                renovate-bot-malefitz = "write"
            }
        }
        wishlist-backend = {
            auto_init           = false
            default_merge_style = "fast-forward-only"

            branch_protection = {
                enabled                = true
                allow_push             = false
                require_signed_commits = true
                status_check_contexts  = ["Release / test (pull_request)"]
            }

            collaborators = {
                renovate-bot-malefitz = "write"
            }

            action_variables = {
                CHAINGUARD_IDENTITY = "dc8a79429d321fd834350776ef0156244eb929a9/0780470be1d89b06"
            }
        }
        wishlist-frontend = {
            auto_init           = false
            default_merge_style = "fast-forward-only"

            branch_protection = {
                enabled                = true
                allow_push             = false
                require_signed_commits = true
                status_check_contexts  = ["Release / test (pull_request)"]
            }

            collaborators = {
                renovate-bot-malefitz = "write"
            }
        }
    }
}

terraform {
    source = "git@github.com:StopDenBus/infrastructure_terraform.git//extern/codeberg/?ref=main"
}
