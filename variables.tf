# Provided in environment as TF_VAR_* variables
variable "github_app_id" { default = null }
variable "github_app_installation_id" { default = null }
variable "github_app_pem_file" { default = null }
variable "app_node_id" { default = null }

variable "organization_name" {
  default = "Mage-OS"
}

variable "administrators" {
  default = [
    "mage-os-ci",
  ]
}

variable "mirror_repositories" {
  default = {
    mirror-adobe-ims = {
      description = "Mage-OS mirror fork of https://github.com/magento/adobe-ims."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-adobe-stock-integration = {
      description = "Mage-OS mirror fork of https://github.com/magento/adobe-stock-integration."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    "mirror-commerce-admin.en" = {
      description = "Mage-OS mirror of https://github.com/AdobeDocs/commerce-admin.en."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-commerce-data-export = {
      description = "Mage-OS mirror fork of https://github.com/magento/commerce-data-export."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    "mirror-commerce-operations.en" = {
      description = "Mage-OS mirror of https://github.com/AdobeDocs/commerce-operations.en."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-composer = {
      description = "Mage-OS mirror fork of https://github.com/magento/composer."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-composer-dependency-version-audit-plugin = {
      description = "Mage-OS mirror fork of https://github.com/magento/composer-dependency-version-audit-plugin."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-composer-root-update-plugin = {
      description = "Mage-OS mirror fork of https://github.com/magento/composer-root-update-plugin."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-data-migration-tool = {
      description = "Mage-OS mirror fork of https://github.com/magento/data-migration-tool."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-devdocs = {
      description = "Mage-OS mirror fork of https://github.com/magento/devdocs."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-inventory = {
      description = "Mage-OS mirror fork of https://github.com/magento/inventory."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-inventory-composer-installer = {
      description = "Mage-OS mirror fork of https://github.com/magento/inventory-composer-installer."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-magento-allure-phpunit = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-allure-phpunit."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-magento-cloud-patches = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-cloud-patches."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-magento-coding-standard = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-coding-standard."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-magento-composer-installer = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-composer-installer."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-magento-zend-cache = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-zend-cache."
      teams       = ["continuous-integration"]
    }

    mirror-magento-zend-db = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-zend-db."
      teams       = ["continuous-integration"]
    }

    mirror-magento-zend-exception = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-zend-exception."
      teams       = ["continuous-integration"]
    }

    mirror-magento-zend-loader = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-zend-loader."
      teams       = ["continuous-integration"]
    }

    mirror-magento-zend-log = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-zend-log."
      teams       = ["continuous-integration"]
    }

    mirror-magento-zend-memory = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-zend-memory."
      teams       = ["continuous-integration"]
    }

    mirror-magento-zend-pdf = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-zend-pdf."
      teams       = ["continuous-integration"]
    }

    mirror-magento-zf-captcha = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-zf-captcha."
      teams       = ["continuous-integration"]
    }

    mirror-magento-zf-db = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-zf-db."
      teams       = ["continuous-integration"]
    }

    mirror-magento-zf-soap = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento-zf-soap."
      teams       = ["continuous-integration"]
    }

    mirror-magento2 = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento2."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-magento2-functional-testing-framework = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento2-functional-testing-framework."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-magento2-page-builder = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento2-page-builder."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-magento2-sample-data = {
      description = "Mage-OS mirror fork of https://github.com/magento/magento2-sample-data."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-module-configurable-sample-data-venia = {
      description = "Mage-OS mirror fork of https://github.com/magento/module-configurable-sample-data-venia."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-page-builder-types = {
      description = "Mage-OS mirror fork of https://github.com/magento/page-builder-types."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-PHPCompatibilityFork = {
      description = "Mage-OS mirror fork of https://github.com/magento/PHPCompatibilityFork."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-quality-patches = {
      description = "Mage-OS mirror fork of https://github.com/magento/quality-patches."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-security-package = {
      description = "Mage-OS mirror fork of https://github.com/magento/security-package."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }

    mirror-zf1 = {
      description = "Mage-OS mirror fork of https://github.com/magento/zf1."
      teams       = ["continuous-integration"]
      topics      = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
    }
  }
}

variable "teams" {
  default = {
    async-events = {
      name        = "async-events"
      description = "Team collaborating on the mageos-async-events repository."
      members = [
        "gowrizrh",
        "avstudnitz",
      ]
    }

    content = {
      name        = "Content"
      description = "Content mergers"
      members = [
        "Vinai",
        "collymore",
        "DavidLambauer",
        "johnprendergast",
        "marcelmtz",
        "melindash",
        "michielgerritsen",
        "Apfelzimt",
      ]
    }

    continuous-integration = {
      name        = "Continuous Integration"
      description = "Continuous Integration"
      members = [
        "mage-os-ci",
      ]
    }

    distribution = {
      name        = "Distribution"
      description = "Distribution mergers"
      members = [
        "Vinai",
        "sprankhub",
        "damienwebdev",
        "rhoerr",
        "dadolun95",
        "marcelmtz",
        "melindash",
        "michielgerritsen",
      ]
    }

    infrastructure = {
      name        = "Infrastructure"
      description = "Infrastructure mergers"
      members = [
        "Vinai",
        "sprankhub",
        "damienwebdev",
        "DavidLambauer",
        "rhoerr",
        "dadolun95",
        "marcelmtz",
        "melindash",
        "michielgerritsen",
      ]
    }

    tech-lead = {
      name        = "Tech-lead"
      description = "Technical leaders"
      members = [
        "Vinai",
        "rhoerr",
      ]
    }
  }
}

variable "repositories" {
  default = {
    dashboard = {
      description = "Mage-OS Dashboard showing an overview of all repositories, issues and pull requests."
      teams       = ["infrastructure"]
      topics      = ["mage-os", "ecommerce", "magento2", "adobecommerce"]
    },

    devdocs-website = {
      description = "Mage-OS devdocs website"
      teams       = ["infrastructure", "content"]
      topics      = ["mage-os", "documentation", "ecommerce", "magento2", "adobecommerce"]
    },

    devdocs = {
      description = "Mage-OS devdocs"
      teams       = ["infrastructure", "content"]
      topics      = ["mage-os", "documentation", "ecommerce", "magento2", "adobecommerce"]
    },

    directory = {
      description = "Explore and discover available open source and free modules (and services) via the Mage-OS admin panel and mage-os.org"
      teams       = ["distribution"]
      users       = ["rhoerr"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "admin", "directory"]
    }

    generate-mirror-repo-js = {
      description                = "Mage-OS packaging implementation (JavaScript)."
      teams                      = ["infrastructure"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["release/*"]
    }

    github-actions = {
      description           = "Mage-OS GitHub Actions for the distribution repositories."
      teams                 = ["infrastructure"]
      topics                = ["mage-os", "devops", "qa", "ecommerce", "ci", "actions", "magento2", "github-actions", "adobecommerce", "hacktoberfest"]
      release_please_branch = "release-please--branches--main--components--github-actions"
    }

    infrastructure = {
      description = "Mage-OS organization infrastructure discussion and GitHub Actions."
      teams       = ["infrastructure"]
      topics      = ["mage-os", "magento", "opentofu", "terraform", "magento2", "adobecommerce"]
    }

    mage-os-installer = {
      description = "Start a new Mage-OS project without worrying about your environment."
      teams       = ["distribution"]
      users       = ["michielgerritsen"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "installer", "ddev", "warden"]
    }

    mage-os-org = {
      description    = "The official Mage-OS website built with Astro."
      teams          = ["content"]
      default_branch = "main"
      homepage_url   = "https://mage-os.org"
    }

    mage-os-org-dns = {
      description = "DNS configuration for the mage-os.org domain."
      teams       = ["infrastructure"]
      topics      = ["mage-os", "dns"]
      visibility  = "private"
    }

    mage-os-website = {
      description  = "Source of the mage-os.org website."
      teams        = ["content"]
      homepage_url = "https://mage-os.org"
      archived     = true
    }

    magento-cache-clean = {
      description    = "A faster drop in replacement for bin/magento cache:clean with file watcher"
      teams          = ["distribution"]
      default_branch = "main"
      topics         = ["mage-os", "magento", "magento2", "adobecommerce", "dev-utility", "cache-manager"]
    }

    mageos-adobe-stock-integration = {
      description                = "This is a Mage-OS fork of the Magento Adobe Stock Integration Project found at https://github.com/magento/adobe-stock-integration."
      default_branch             = "main"
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["develop"]
    }

    mageos-async-events = {
      description                = "This is a Mage-OS repo for the porting of the Magento Asynchronous Events Project found at https://github.com/aligent/magento-async-events."
      teams                      = ["distribution", "async-events"]
      default_branch             = "4.x"
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["*.x", "main"]
    }

    mageos-async-events-sinks = {
      description = "This is a mono repository for different event sinks for mageos-async-events."
      teams       = ["distribution", "async-events"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
    }

    mageos-async-events-aws = {
      description         = "This module provides events integrations to AWS."
      teams               = ["distribution", "async-events"]
      topics              = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "aws"]
      is_part_of_monorepo = true
    }

    mageos-async-events-azure = {
      description         = "This module provides events integrations to Azure."
      teams               = ["distribution", "async-events"]
      topics              = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "azure"]
      is_part_of_monorepo = true
    }

    mageos-async-events-gcp = {
      description         = "This module provides events integrations to GCP."
      teams               = ["distribution", "async-events"]
      topics              = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "gcp"]
      is_part_of_monorepo = true
    }

    mageos-async-events-admin-ui = {
      description = "This module provides an admin UI for the Mage-OS Asynchronous Events module."
      teams       = ["distribution", "async-events"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
    }

    mageos-commerce-data-export = {
      description = "This is a Mage-OS fork of the Magento Commerce Data Export Project found at https://github.com/magento/commerce-data-export."
      teams       = ["distribution"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
    }

    mageos-common-async-events = {
      description = "This module implements the most common events like order creation or customer change for the Mage-OS Asynchronous Events module."
      teams       = ["distribution", "async-events"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
    }

    mageos-composer = {
      description                = "This is a Mage-OS fork of the Magento Composer package Project found at https://github.com/magento/composer."
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["develop"]
    }

    mageos-composer-dependency-version-audit-plugin = {
      description                = "This is a Mage-OS fork of the validating Magento packages through a composer plugin Project found at https://github.com/magento/composer-dependency-version-audit-plugin."
      default_branch             = "mage-os"
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["main"]
    }

    mageos-composer-root-update-plugin = {
      description                = "This is a Mage-OS fork of the Magento Composer Root Update Plugin found at https://github.com/magento/composer-root-update-plugin."
      default_branch             = "main"
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["develop"]
    }

    mageos-inventory = {
      description                = "This is a Mage-OS fork of the Magento Inventory Project (a.k.a MSI) found at https://github.com/magento/inventory."
      default_branch             = "main"
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["develop"]
    }

    mageos-inventory-composer-installer = {
      description                = "This is a Mage-OS fork of the Inventory Composer Installer Project found at https://github.com/magento/inventory-composer-installer."
      default_branch             = "main"
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["master"]
    }

    mage-os-led-lamp = {
      description = "Source files for the Mage-OS Led Lamp"
      teams       = ["content"]
      topics      = ["mage-os", "magento", "magento2", "adobecommerce", "office-utility", "3d-printing"]
    }

    mageos-magento-allure-phpunit = {
      description                = "This is a Mage-OS fork of the Allure PHPUnit adapter found at https://github.com/magento/magento-allure-phpunit."
      teams                      = ["distribution"]
      topics                     = ["mage-os", "mirror", "magento", "php", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["main"]
    }

    mageos-magento-coding-standard = {
      description                = "This is a Mage-OS fork of the Magento Coding Standard found at https://github.com/magento/magento-coding-standard."
      default_branch             = "main"
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["develop"]
    }

    mageos-magento-composer-installer = {
      description                = "This is a Mage-OS fork of the Magento Composer Installer Project found at https://github.com/magento/magento-composer-installer."
      default_branch             = "main"
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["master"]
    }

    mageos-magento-zend-cache = {
      description                = "This is a Mage-OS fork of the Zend_Cache Project found at https://github.com/magento/magento-zend-cache."
      default_branch             = "mage-os"
      teams                      = ["distribution"]
      branch_protection_patterns = ["main"]
    }

    mageos-magento-zend-db = {
      description                = "This is a Mage-OS fork of the Zend_Db Project found at https://github.com/magento/magento-zend-db."
      default_branch             = "mage-os"
      teams                      = ["distribution"]
      branch_protection_patterns = ["main"]
    }

    mageos-magento-zend-exception = {
      description                = "This is a Mage-OS fork of the Zend_Exception Project found at https://github.com/magento/magento-zend-exception."
      default_branch             = "mage-os"
      teams                      = ["distribution"]
      branch_protection_patterns = ["main"]
    }

    mageos-magento-zend-loader = {
      description                = "This is a Mage-OS fork of the Zend_Loader Project found at https://github.com/magento/magento-zend-loader."
      default_branch             = "mage-os"
      teams                      = ["distribution"]
      branch_protection_patterns = ["main"]
    }

    mageos-magento-zend-log = {
      description                = "This is a Mage-OS fork of the Zend_Log Project found at https://github.com/magento/magento-zend-log."
      default_branch             = "mage-os"
      teams                      = ["distribution"]
      branch_protection_patterns = ["main"]
    }

    mageos-magento-zend-memory = {
      description                = "This is a Mage-OS fork of the Zend_Memory Project found at https://github.com/magento/magento-zend-memory."
      default_branch             = "mage-os"
      teams                      = ["distribution"]
      branch_protection_patterns = ["main"]
    }

    mageos-magento-zend-pdf = {
      description                = "This is a Mage-OS fork of the Zend_Pdf Project found at https://github.com/magento/magento-zend-pdf."
      default_branch             = "mage-os"
      teams                      = ["distribution"]
      branch_protection_patterns = ["main"]
    }

    mageos-magento-zf-captcha = {
      description                = "This is a Mage-OS fork of the Zend_Captcha Project found at https://github.com/magento/magento-zf-captcha."
      default_branch             = "main"
      teams                      = ["distribution"]
      branch_protection_patterns = ["*.x"]
    }

    mageos-magento-zf-db = {
      description                = "This is a Mage-OS fork of the Zend_Db Project found at https://github.com/magento/magento-zf-db."
      default_branch             = "main"
      teams                      = ["distribution"]
      branch_protection_patterns = ["*.x"]
    }

    mageos-magento-zf-soap = {
      description                = "This is a Mage-OS fork of the Zend_Soap Project found at https://github.com/magento/magento-zf-soap."
      default_branch             = "main"
      teams                      = ["distribution"]
      branch_protection_patterns = ["*.x"]
    }

    mageos-magento2 = {
      description                = "This is the Mage-OS fork of the Magento core at https://github.com/magento/magento2. Mage-OS is an independent nonprofit distribution of Magento Open Source. We are not associated with Adobe or Magento in any way. Issues and PRs are welcome."
      default_branch             = "main"
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["*-develop", "release/*"]
    }

    mageos-magento2-functional-testing-framework = {
      description                = "This is a Mage-OS fork of the Magento 2 Functional Testing Framework found at https://github.com/magento/magento2-functional-testing-framework."
      default_branch             = "main"
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["develop"]
    }

    mageos-magento2-page-builder = {
      description                = "This is a Mage-OS fork of the Magento2 PageBuilder Project found at https://github.com/magento/magento2-page-builder."
      default_branch             = "main"
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["develop"]
    }

    mageos-magento2-sample-data = {
      description                = "This is a Mage-OS fork of the Magento 2 Sample Data Project found at https://github.com/magento/magento2-sample-data."
      default_branch             = "main"
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["*-develop"]
    }

    mageos-PHPCompatibilityFork = {
      description                = "This is a Mage-OS fork of the Magento 2 PHPCompatibility fork found at https://github.com/magento/PHPCompatibilityFork."
      default_branch             = "main"
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["develop"]
    }

    mageos-security-package = {
      description                = "This is a Mage-OS fork of the Magento Security Extensions Project found at https://github.com/magento/security-package."
      default_branch             = "main"
      teams                      = ["distribution"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      branch_protection_patterns = ["develop"]
    }

    magento-gitpod = {
      description = "Mage-OS Mirror & Nightly Build Instances In One Click"
      teams       = ["infrastructure"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
      archived    = true
    }

    meta = {
      description = "This is a Mage-OS repo for documents like the contribution/review guidelines."
      teams = [
        "tech-lead",
        "infrastructure",
        "content",
        "distribution",
        "continuous-integration"
      ]
      topics = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce"]
    }

    migrate-m2-to-mageos = {
      description = "Composer package to easily migrate a Magento 2 instance to Mage-OS"
      teams       = ["distribution"]
      users       = ["michielgerritsen"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "migration", "composer"]
    }

    module-admin-activity-log = {
      description = "Admin Activity Logs for Magento and Mage-OS (forked from kiwicommerce/magento2-admin-activity)"
      teams       = ["distribution"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "admin", "logging"]
    }

    module-aeo = {
      description = "AI discoverability for Mage-OS and Magento: llms.txt, llms-full.txt, llms.jsonl, and AI crawler robots directives"
      teams       = ["distribution"]
      users       = ["Sental"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "seo", "aeo", "ai", "llms-txt"]
    }

    module-ai-base = {
      description = "Configure AI providers in one place, with a shared client for modules to use and a dashboard showing per-module AI spend"
      teams       = ["distribution"]
      users       = ["michielgerritsen"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "ai", "llm", "admin"]
    }

    module-automatic-translation = {
      description = "Automatic AI content translation for Mage-OS"
      teams       = ["distribution"]
      users       = ["SamueleMartini", "dadolun95"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "ai", "i18n"]
    }

    module-demo-package = {
      description = "An empty module that does nothing except being installable and testable. Used in CI."
      teams       = ["distribution"]
      topics      = []
    }

    module-faq = {
      description = "FAQ management for Mage-OS and Magento with a widget, Page Builder content type, and FAQPage structured data"
      teams       = ["distribution"]
      users       = ["Sental"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "seo", "faq", "page-builder"]
    }

    module-inventory-reservations-grid = {
      description = "See and manage Magento inventory reservations"
      teams       = ["distribution"]
      users       = ["davidtabat"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "inventory", "admin"]
    }

    module-meta-robots-tag = {
      description = "Control robots NOINDEX/NOFOLLOW tags per page, category, and product"
      teams       = ["distribution"]
      users       = ["SamueleMartini"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "seo"]
    }

    module-page-builder-widget = {
      description = "Native Magento Page Builder support for CMS Widgets"
      teams       = ["distribution"]
      users       = ["dadolun95"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "page-builder", "admin"]
    }

    module-pagebuilder-template-import-export = {
      description = "Import/Export Magento Page Builder templates"
      teams       = ["distribution"]
      users       = ["dadolun95"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "page-builder", "admin", "sync"]
    }

    module-passkey-auth = {
      description = "Log in to your customer account with passkey authentication"
      teams       = ["distribution"]
      users       = ["rhoerr"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "authentication", "passkey", "webauthn"]
    }

    module-rma = {
      description = "Return Merchandise Authorization (RMA) for Mage-OS / Magento"
      teams       = ["distribution"]
      users       = ["SamueleMartini"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "rma", "returns"]
    }

    module-seo = {
      description                = "Comprehensive SEO and AEO for Mage-OS and Magento: structured data, Open Graph, canonical/robots, hreflang, and sitemaps"
      teams                      = ["distribution"]
      users                      = ["Sental"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "seo", "aeo", "structured-data"]
      branch_protection_patterns = ["release/*"]
    }

    module-shopping-feed = {
      description                = "Product feed generation for Mage-OS and Magento Open Source. Includes Google Shopping, Local Inventory, Promotions, Meta, Microsoft, TikTok, and Pinterest presets, custom mappings, filters, scheduling, FTP/SFTP delivery, and an optional migration companion for Rocket Shopping Feeds."
      teams                      = ["distribution"]
      users                      = ["mattmacrocket"]
      topics                     = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "shopping-feed", "google-shopping"]
      branch_protection_patterns = ["release/*"]
    }

    module-theme-adminhtml-switcher = {
      description = "Admin theme switcher for Magento"
      teams       = ["distribution"]
      users       = ["artKozynets"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "admin"]
    }

    module-theme-optimization = {
      description = "bfcache, speculative loading, and view transitions for Magento"
      teams       = ["distribution"]
      users       = ["rhoerr"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "extension", "performance", "cwv"]
    }

    namespace = {
      description = "This repository serves to register the mage-os packagist namespace."
      teams       = ["infrastructure"]
      topics      = []
    }

    php-dependency-list = {
      description = "Determine PHP class source dependencies file within a project"
      teams       = ["infrastructure"]
      topics      = ["mage-os", "magento", "php"]
    }

    terraform = {
      description = "OpenTofu files for managing the organization repository permissions."
      teams       = ["infrastructure"]
      topics      = ["mage-os"]
    }

    theme-adminhtml-m137 = {
      description = "M137 Admin Theme for Magento/Mage-OS"
      teams       = ["distribution"]
      users       = ["artKozynets"]
      topics      = ["mage-os", "magento", "ecommerce", "magento2", "adobecommerce", "mage-os-lab", "theme", "admin"]
    }
  }
}
