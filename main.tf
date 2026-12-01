
terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "pipeline_demo" {
  input = {
    project       = "Terraform-Jenkins-GitLab"
    backend       = "GitLab HTTP Remote State"
    cloud_service = "No AWS resources required"
  }git add main.tf Jenkinsfile
git commit -m "Update Terraform and Jenkins pipeline"
git push origin main
}

output "project_name" {
  value = terraform_data.pipeline_demo.output.project
}

output "backend_type" {
  value = terraform_data.pipeline_demo.output.backend
}

output "cloud_service" {
  value = terraform_data.pipeline_demo.output.cloud_service
}
