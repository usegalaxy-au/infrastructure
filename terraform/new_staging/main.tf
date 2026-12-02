# SSH key pair
resource "openstack_compute_keypair_v2" "ga_admin_training" {
  name       = "ga_admin_training"
  public_key = file(pathexpand("~/.ssh/id_rsa.pub"))
}

/*
# New staging instance
resource "openstack_compute_instance_v2" "new_staging" {
  name            = "new_staging"
  image_id        = "49c52210-aa76-46e6-b8fb-e800daeb7326"
  flavor_name     = "r3.large"
  key_pair        = openstack_compute_keypair_v2.ga_admin_training.name
  security_groups = ["SSH"]
  availability_zone = "melbourne-qh2"

}

# 500 GB storage volume
resource "openstack_blockstorage_volume_v3" "new_staging" {
  name = "new_staging"
  size = 500
  availability_zone = "melbourne-qh2"
}

# Attach the volume to the staging instance
resource "openstack_compute_volume_attach_v2" "new_staging" {
  instance_id = openstack_compute_instance_v2.new_staging.id
  volume_id   = openstack_blockstorage_volume_v3.new_staging.id
}
*/
