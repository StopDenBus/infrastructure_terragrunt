include "root" {
    path = find_in_parent_folders("root.hcl")
    merge_strategy = "deep"
}

inputs = {
    vault_address         = "https://vault.gusek.info"
    codeberg_secret_mount = "secrets"
    codeberg_secret_name  = "codeberg"
    codeberg_secret_key   = "terraform_token"

    import_repositories = ["samba"]

    repositories = {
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
            auto_init = false
        }
        wishlist-frontend = {
            auto_init = false
        }
    }
}

terraform {
    # source = "git@github.com:StopDenBus/infrastructure_terraform.git//extern/codeberg/?ref=main"
    source = "/home/micha/git/infrastructure_terraform//extern/codeberg"
}
