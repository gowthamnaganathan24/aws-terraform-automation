
module "networking" {
  source = "./modules/networking"

  vpc_cidr = "10.0.0.0/16"
}

module "ec2" {
  source = "./modules/ec2"

  vpc_id               = module.networking.vpc_id
  subnet_id            = module.networking.public_subnet_ids[0]
  iam_instance_profile = module.iam.instance_profile_name
}
module "s3" {
  source      = "./modules/s3"
  bucket_name = "guvi-project3-app-916592808279"
}
module "iam" {
  source     = "./modules/iam"
  bucket_arn = module.s3.bucket_arn
}