terraform {
    required_providers {
        openstack = {
            source = "terraform-provider-openstack/openstack"
            version = ">= 3.0.0"
        }
        ovh = {
            source = "ovh/ovh"
            version = ">= 2.7.0"
        }
    }
}

provider "openstack" {
    auth_url = var.openstack_auth_url
    domain_name = var.openstack_domain_name
}

provider "ovh" {
    endpoint = "ovh-eu"
    application_key = var.ovh_application_key
    application_secret = var.ovh_application_secret
    consumer_key = var.ovh_consumer_key
}