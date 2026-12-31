# Every repository in the hononeko org. Settings left out use the standard in modules/repository.
# Removing a repository from this map archives it.
locals {
  github_actions = 15368
  gitguardian    = 46505

  codeql = [{ tool = "CodeQL" }]

  # validate / Lint & Test, both image builds and GitGuardian.
  image_checks = [
    { context = "validate / Lint & Test", integration_id = local.github_actions },
    { context = "image / Image (amd64)", integration_id = local.github_actions },
    { context = "image / Image (arm64)", integration_id = local.github_actions },
    { context = "GitGuardian Security Checks", integration_id = local.gitguardian },
  ]

  repos = {
    ".github" = {}

    actions = {
      description = "Shared GitHub Actions: Conventional Commit versioning and grouped release notes"
      ruleset = {
        status_checks = [for c in [
          "validate / Lint & Test",
          "validate / Lint actions",
          "validate / Coverage action",
          "validate / Run the actions",
          "validate / Snapshot version",
          "validate / Smoke test action",
          "validate / Bun setup action",
          "validate / Gradle setup action (exact version from .java-version)",
          "validate / Gradle setup action (feature release and distribution inputs)",
          "validate / Version rules (feat)",
          "validate / Version rules (fix)",
          "validate / Version rules (docs and test only)",
          "validate / Version rules (bang)",
          "validate / Version rules (footer)",
          "validate / Version rules (mentioned, not a footer)",
          "validate / Version rules (feat mentioned in a fix)",
          "GitGuardian Security Checks",
        ] : { context = c }]
        code_scanning = local.codeql
      }
    }

    agentic-ticket-proxy = {
      description = "Outbound-polling orchestrator automating Kaneo development tickets with Claude/Antigravity, Telegram HITL, and multi-repo Git worktrees"
      topics      = ["automation", "claude-code", "homelab", "kaneo", "kotlin", "ktor", "kubernetes", "telegram"]
      visibility  = "private"
      template    = null
    }

    bw-cli-docker = {
      description          = "Simple Docker Image wrapper that runs the Bitwarden CLI and exposes it as a simple REST API webhook"
      codeql_default_setup = false
      ruleset = {
        status_checks = [
          { context = "test-and-build", integration_id = local.github_actions },
          { context = "GitGuardian Security Checks", integration_id = local.gitguardian },
        ]
      }
    }

    cs-edl-bouncer = {
      description          = "Lightweight, zero-dependency CrowdSec External Dynamic List (EDL) bouncer with CIDR aggregation and deterministic sharding"
      codeql_default_setup = false
      ruleset = {
        status_checks        = local.image_checks
        strict_status_checks = true
        code_scanning        = local.codeql
      }
    }

    doppel = {
      description          = "Manage multiple Git accounts per folder: commit identity, SSH auth and signing keys"
      homepage_url         = "https://hononeko.app/doppel/"
      codeql_default_setup = false
      ruleset = {
        status_checks = [
          { context = "validate / Lint & Test", integration_id = local.github_actions },
          { context = "validate / Test (macOS)", integration_id = local.github_actions },
          { context = "validate / Test (Git 2.34)", integration_id = local.github_actions },
          { context = "validate / Compile (linux/amd64)", integration_id = local.github_actions },
          { context = "validate / Compile (linux/arm64)", integration_id = local.github_actions },
          { context = "validate / Compile (darwin/amd64)", integration_id = local.github_actions },
          { context = "validate / Compile (darwin/arm64)", integration_id = local.github_actions },
          { context = "GitGuardian Security Checks", integration_id = local.gitguardian },
        ]
        code_scanning = local.codeql
      }
    }

    electric-pickle = {
      visibility = "private"
    }

    homelab-launchpad = {
      description          = "Modular homelab startpage and launchpad with auto-discovery for HTTP Routes, ArgoCD GitOps sync status, and real-time cluster telemetry."
      codeql_default_setup = false
      ruleset = {
        dismiss_stale_reviews_on_push     = true
        required_review_thread_resolution = true
        status_checks = [for c in [
          "validate / Lint, Test & Build",
          "image / Image (amd64)",
          "image / Image (arm64)",
          "CodeQL",
          "GitGuardian Security Checks",
        ] : { context = c }]
      }
    }

    hononeko-site = {
      description  = "Landing pages for hononeko tools on hononeko.app, served by a Cloudflare Worker"
      homepage_url = "https://hononeko.app"
      topics       = ["cloudflare-workers", "landing-page", "static-site"]
    }

    homelab-utils-docker = {
      description = "Lean, purpose-built Docker utility images for homelab workloads"
      ruleset = {
        status_checks = [
          { context = "Lint", integration_id = local.github_actions },
          { context = "k8s-backup-tools / Image (amd64)", integration_id = local.github_actions },
          { context = "k8s-backup-tools / Image (arm64)", integration_id = local.github_actions },
          { context = "k8s-config-tools / Image (amd64)", integration_id = local.github_actions },
          { context = "k8s-config-tools / Image (arm64)", integration_id = local.github_actions },
          { context = "GitGuardian Security Checks", integration_id = local.gitguardian },
        ]
        code_scanning = local.codeql
      }
    }

    koshin = {
      description          = "Stateless, horizontally scalable Renovate CLI orchestrator (Kotlin/Ktor, NATS JetStream, Valkey)"
      homepage_url         = "https://hononeko.app/koshin/"
      codeql_default_setup = false
      ruleset = {
        status_checks = [
          { context = "Build & Code Verification / Build & Code Verification", integration_id = local.github_actions },
          { context = "Integration Tests", integration_id = local.github_actions },
          { context = "Validate Manifests", integration_id = local.github_actions },
          { context = "Image Build & Smoke Test / Image (proxy, amd64)", integration_id = local.github_actions },
          { context = "Image Build & Smoke Test / Image (proxy, arm64)", integration_id = local.github_actions },
          { context = "Image Build & Smoke Test / Image (worker, amd64)", integration_id = local.github_actions },
          { context = "Image Build & Smoke Test / Image (worker, arm64)", integration_id = local.github_actions },
          { context = "GitGuardian Security Checks", integration_id = local.gitguardian },
        ]
        code_scanning = local.codeql
      }
    }

    kuroha = {
      description = "Private zero-trust Telegram-to-Antigravity ACP personal homelab AI agent with tiered approvals and cluster-tailored MCPs"
      topics      = ["acp", "antigravity", "homelab", "kotlin", "ktor", "kubernetes", "mcp", "telegram"]
      visibility  = "private"
      template    = null
    }

    lldap-pocketid-sync = {
      description          = "Event-driven PostgreSQL LISTEN/NOTIFY and webhook bridge triggering immediate Pocket ID v3 LDAP syncs on LLDAP changes"
      topics               = ["go", "homelab", "kubernetes", "lldap", "pocket-id", "postgresql"]
      template             = null
      codeql_default_setup = false
      ruleset = {
        status_checks        = local.image_checks
        strict_status_checks = true
        code_scanning        = local.codeql
      }
    }

    media-webhook-notifier = {
      description          = "Lightweight native Kotlin media webhook notifier with live Telegram progress cards"
      codeql_default_setup = false
      ruleset = {
        dismiss_stale_reviews_on_push = true
        status_checks = [
          { context = "validate / Lint & Test", integration_id = local.github_actions },
          { context = "validate / Integration Tests", integration_id = local.github_actions },
          { context = "GitGuardian Security Checks", integration_id = local.gitguardian },
        ]
        code_scanning = local.codeql
      }
    }

    minecraft-operator = {
      visibility = "private"
    }

    miru = {
      description  = "Fast, security-hardened media server monitor, live stream tracker, playback history & library analytics for Plex, Jellyfin, and Silo (Tautulli alternative) — Kotlin/Ktor + SvelteKit PWA"
      homepage_url = "https://hononeko.app/miru/"
      topics = [
        "analytics",
        "docker",
        "helm",
        "homelab",
        "jellyfin",
        "kotlin",
        "ktor",
        "kubernetes",
        "media-server",
        "plex",
        "prometheus",
        "self-hosted",
        "silo",
        "sveltekit",
        "tautulli-alternative",
        "telemetry",
      ]
    }

    miru-demo = {
      description  = "Live read-only demo stack, 5-server mock media suite, and edge proxy for Miru"
      homepage_url = "https://demo.miru.hononeko.app"
      topics       = ["bun", "demo", "docker", "homelab", "keda", "kubernetes", "miru"]
      template     = null
    }

    qbit-gluetun-sync = {
      description          = "Lightweight, event-driven Go sidecar that synchronizes dynamic port forwarding from Gluetun (ProtonVPN/WireGuard) to qBittorrent via WebUI."
      codeql_default_setup = false
      ruleset = {
        status_checks = local.image_checks
        code_scanning = local.codeql
      }
    }

    qbit-ntfy-sidecar = {
      description          = "A lightweight Go-based sidecar that monitors qBittorrent downloads and sends real-time progress updates and completion alerts to ntfy"
      codeql_default_setup = false
      ruleset = {
        status_checks        = local.image_checks
        strict_status_checks = true
        code_scanning        = local.codeql
      }
    }

    relay-obsidian-sync = {
      description = "Self-hosted, end-to-end encrypted real-time sync server and Obsidian plugin"
      topics      = ["e2ee", "homelab", "kotlin", "ktor", "obsidian", "obsidian-plugin", "self-hosted", "sync", "typescript"]
      visibility  = "private"
      template    = null
    }

    renovate-config = {
      description = "Shared Renovate configuration presets for the hononeko organization"
      template    = null
    }

    repo-template = {
      is_template = true
    }

    sshx = {
      description          = "Modern, responsive TUI SSH connection manager and OpenSSH config wizard built with Charm"
      homepage_url         = "https://hononeko.app/sshx/"
      codeql_default_setup = false
      ruleset = {
        status_checks = [
          { context = "validate / Lint & Test", integration_id = local.github_actions },
          { context = "validate / Test (macos-latest)", integration_id = local.github_actions },
          { context = "validate / Test (windows-latest)", integration_id = local.github_actions },
          { context = "validate / Compile (linux/amd64)", integration_id = local.github_actions },
          { context = "validate / Compile (linux/arm64)", integration_id = local.github_actions },
          { context = "validate / Compile (darwin/amd64)", integration_id = local.github_actions },
          { context = "validate / Compile (darwin/arm64)", integration_id = local.github_actions },
          { context = "validate / Compile (windows/amd64)", integration_id = local.github_actions },
          { context = "GitGuardian Security Checks", integration_id = local.gitguardian },
        ]
        code_scanning = local.codeql
      }
    }

    thread-udp-proxy = {
      description          = "Tiny UDP NAT relay that pins Matter traffic to a Thread mesh through one OpenThread Border Router"
      topics               = ["homelab", "kubernetes", "matter", "openthread", "otbr", "thread"]
      codeql_default_setup = false
      ruleset = {
        status_checks = local.image_checks
        code_scanning = local.codeql
      }
    }

    tofu-github = {
      description = "OpenTofu configuration for the hononeko GitHub org"
      topics      = ["opentofu", "github"]
      ruleset = {
        status_checks = [{ context = "Validate", integration_id = local.github_actions }]
      }
    }

    traefik-plugin-cloudflare-realip = {
      description          = "Traefik plugin: trust CF-Connecting-IP from Cloudflare ranges for X-Forwarded-For / X-Real-Ip"
      codeql_default_setup = false
      ruleset = {
        status_checks = [
          { context = "validate / Lint & Test", integration_id = local.github_actions },
          { context = "validate / Yaegi", integration_id = local.github_actions },
          { context = "validate / Traefik E2E (fastProxy false)", integration_id = local.github_actions },
          { context = "validate / Traefik E2E (fastProxy true)", integration_id = local.github_actions },
          { context = "GitGuardian Security Checks", integration_id = local.gitguardian },
        ]
        code_scanning = local.codeql
      }
    }

    unraid-templates = {
      description  = "Official Unraid Community Apps templates for Hononeko self-hosted applications (Miru)"
      homepage_url = "https://hononeko.app/miru/"
      topics       = ["homelab", "miru", "self-hosted", "unraid", "unraid-template"]
      template     = null
    }
  }
}

module "repo" {
  source   = "./modules/repository"
  for_each = local.repos

  name   = each.key
  config = each.value
}

output "repos" {
  value = { for name, repo in module.repo : name => repo.html_url }
}
