region               = "ap-south-1"
vpc_name             = "Prod-Vpc"
prod_vpc_cidr        = "10.150.0.0/16"
az                   = ["ap-south-1a", "ap-south-1b"]
Public_Subnets_cidr  = ["10.150.1.0/24", "10.150.2.0/24", "10.150.3.0/24"]
Private_Subnets_cidr = ["10.150.10.0/24", "10.150.20.0/24", "10.150.30.0/24"]
env                  = "Dev"
ami = {
  ap-south-1 = "ami-02d26659fd82cf299"
  us-east-1  = "ami-0360c520857e3138f"
}
key = {
  ap-south-1 = "Default_Key"
  us-east-1  = "Default_Key"
}
instance_type = "t2.micro"
