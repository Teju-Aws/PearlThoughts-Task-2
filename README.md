# AWS EC2 Launch 

## Task Objective
- Learn AWS core concepts and Terraform.
- Launch an EC2 instance manually in AWS.
- Provision an EC2 instance using Terraform.
- Document the entire process.

---

1️⃣ Manual EC2 Launch

Steps to create/Launch  AWS EC2:

1.Before creating /launching EC2 instance firstly,we need to create VPC,subnets,internet gateway,nat gateway,security groups & all.
2.next Login to AWS console in that name & tags section give the name
3.Select AMI for your instance,in my case i selected amazon linux 2023
4.select instance type & create a keypair new one or you can use existing key pair also
6.then select the vpc,subnets & security groups created
7.Enable public ip if you want to create a private server
8.Disable public ip if you want to create a private server
9.finally click on launch instance
10.once the instance launched ssh into it by using console or from command prompt also


 # PearlThoughts Task 2
By using terraform how to create ec2 instance:


Steps:

what is terraform?

Terraform is nothing but a infrastructure as a code...where you no need to create manually everything ....in this you will write a code & applying terraform init,terraform plan,& terraform apply -auto-approve ....it will create the instance you provided in main.tf
    
here you also need to focus that in terraform all files are ended with .tf,in provider.tf you are going to mention the providers like terraform ,version & in which region you are going to launch the instance,in main.tf you are mentioning all the vpc,subnets & all...i varaibles.tf you are going to provide the info about the variables you are using...


so,when you ran terraform init first request will goes to terraform registry

when you ran terraform  apply a state file is created as terraform.tfstate  ....Means After terraform apply, Terraform stores the details of the created and managed resources such as IDs and current attributes in the state file.
