1. What is Infrastructure as Code (IaC)? Give 2 benefits over creating resources by clicking in the AWS Console.

Infrastructure as Code (IaC) is a way of creating and managing infrastructure like virtual machines, networks, and storage using code instead of manually clicking and creating them in the AWS Console.
Two benefits:
1.Automation
2.Consistency


2. What is the difference between Terraform and AWS CloudFormation?

Terraform and AWS CloudFormation are both Infrastructure as Code tools used to create and manage cloud resources.
Terraform: Developed by HashiCorp. It supports multiple cloud platforms like AWS, Azure, and Google Cloud.
AWS CloudFormation: Developed by Amazon Web Services (AWS). It is mainly used to create and manage resources within AWS.


3. Is Terraform declarative or imperative? Explain with an example.

Terraform is a declarative tool.
Declarative means we tell Terraform what we want to create, and Terraform automatically decides how to create it and we dont write it as individual steps.


4. What is a provider in Terraform?

A provider is a plugin that allows Terraform to communicate with a cloud platform or service and manage its resources.
For example:
AWS provider – Used to manage AWS resources.
Azure provider – Used to manage Azure resources.
Google Cloud provider – Used to manage Google Cloud resources.


5. What is the state file (terraform.tfstate) and why should you never edit it by hand?

The Terraform state file (terraform.tfstate) is a file that stores information about the infrastructure managed by Terraform.
we should not edit because , 
It contains important information about the infrastructure.
Manual changes can make the state file inconsistent with the actual infrastructure.
It may cause errors or unexpected changes when running Terraform commands.
It may contain sensitive information, so it must be stored securely.


6. The AWS CLI saves credentials in the ~/.aws/credentials file and other configuration details, such as the default region and output format, in the ~/.aws/config file.

These credentials contain sensitive information, including the AWS Access Key ID and Secret Access Key. If we push these files to GitHub, unauthorized people may access our AWS account, create or delete resources, and cause unexpected charges.
Therefore, AWS credentials must always be kept private and should never be uploaded to GitHub.


7. What happens if you don't pin the provider version? Why is pinning a good practice?
If we don't specify a provider version, Terraform may install a newer compatible version of the provider when initializing the project. Different versions may introduce changes or unexpected behavior, which can cause our Terraform configuration to work differently.



8. ommand	What did it do?	Files or folders created/changed
terraform init	
Initializes the Terraform working directory and downloads the required provider plugins.	
Creates .terraform/ and .terraform.lock.hcl.

terraform validate	
Checks whether the Terraform configuration has valid syntax and structure.	
No files normally changed.

terraform fmt	
Automatically formats Terraform code to make it clean and readable.
Updates main.tf if formatting changes are needed.

terraform plan	
Shows what resources Terraform will create, update, or destroy before applying changes.	
May create or update terraform.tfstate related local metadata/cache files, but does not create AWS resources.

terraform apply	
Applies the planned changes and creates or updates the actual AWS resources.	
Creates or updates terraform.tfstate.


terraform destroy	
Deletes the infrastructure managed by the Terraform configuration.	
Updates the state file; does not necessarily delete the state file itself.



9. In the plan output, what do the symbols +, - and ~ mean?

+ (Create): Creates a new resource.
- (Destroy): Deletes an existing resource.
~ (Update): Modifies an existing resource without replacing it.
These symbols help us understand what Terraform will change before applying the changes.


10. What error do you get if you use a bucket name that already exists (for example, test)?

AWS S3 bucket names must be globally unique across all AWS accounts.
If we try to create a bucket using a name that is already owned by another AWS account, AWS returns an error similar to:
BucketAlreadyExists
This means the bucket name is already taken, so we need to choose another unique name.



11. Open terraform.tfstate . Find and write down the instance's values
id  ---------------------   i-0ecfc1def13455025
public_ip ---------------   52.66.253.103
availability_zone  ------ 	ap-south-1b



12.  Run terraform plan again without changing anything. What does it say? Why
No changes. Your infrastructure matches the configuration.