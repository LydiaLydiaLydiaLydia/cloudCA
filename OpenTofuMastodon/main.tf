# resource type is ovh_cloud_project_database 
# resource is top level keyword, the resource type is provider-defined (ie ovh_cloud)
# and then the name i'm giving it is mastodon_postgres

resource "ovh_cloud_project_database" "mastodon_postgres" {
    # the cloud project id : where to build the resource
    service_name = var.ovh_service_name
    description = "mastodon-postgres"
    engine = "postgresql"
    version = "15"
    # the ovh service plan 
    plan = "essential"
    nodes {
        region = "GRA"
    }
    # the hardware 'flavour' : this means 1vCore , 4GB of RAM
    flavor = "db1-4"
}

resource "ovh_cloud_project_database" "mastodon_redis" {
    service_name = var.ovh_service_name
    description = "mastodon-redis"
    engine = "valkey"
    version = "8.0"
    plan = "essential"
    nodes {
        region = "GRA"
    }
    flavor = "db1-4"
}

# these two outputs are me printing the hostnames of the resources I've just created
output "postgres_host" {
    value = ovh_cloud_project_database.mastodon_postgres.endpoints[0].domain
}

output "redis_host" {
    value = ovh_cloud_project_database.mastodon_redis.endpoints[0].domain
}