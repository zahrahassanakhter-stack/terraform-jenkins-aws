
pipeline {
    agent any

    tools {
        terraform 'Terraform'
    }

    stages {

        stage('Git Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Terraform Version') {
            steps {
                bat 'terraform version'
            }
        }

        stage('Terraform Init') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'gitlab-terraform-state',
                        usernameVariable: 'TF_HTTP_USERNAME',
                        passwordVariable: 'TF_HTTP_PASSWORD'
                    )
                ]) {
                    withEnv([
                        'TF_HTTP_ADDRESS=https://gitlab.com/api/v4/projects/89669205/terraform/state/terraform-jenkins',
                        'TF_HTTP_LOCK_ADDRESS=https://gitlab.com/api/v4/projects/89669205/terraform/state/terraform-jenkins/lock',
                        'TF_HTTP_LOCK_METHOD=POST',
                        'TF_HTTP_UNLOCK_ADDRESS=https://gitlab.com/api/v4/projects/89669205/terraform/state/terraform-jenkins/lock',
                        'TF_HTTP_UNLOCK_METHOD=DELETE',
                        'TF_HTTP_RETRY_WAIT_MIN=5'
                    ]) {
                        bat 'terraform init -reconfigure'
                        bat 'terraform validate'
                        bat 'terraform plan -out=tfplan'
                    }
                }
            }
        }

        stage('Terraform Apply') {
            steps {
                input message: 'Do you want to apply the Terraform configuration?'

                withCredentials([
                    usernamePassword(
                        credentialsId: 'gitlab-terraform-state',
                        usernameVariable: 'TF_HTTP_USERNAME',
                        passwordVariable: 'TF_HTTP_PASSWORD'
                    )
                ]) {
                    withEnv([
                        'TF_HTTP_ADDRESS=https://gitlab.com/api/v4/projects/89669205/terraform/state/terraform-jenkins',
                        'TF_HTTP_LOCK_ADDRESS=https://gitlab.com/api/v4/projects/89669205/terraform/state/terraform-jenkins/lock',
                        'TF_HTTP_LOCK_METHOD=POST',
                        'TF_HTTP_UNLOCK_ADDRESS=https://gitlab.com/api/v4/projects/89669205/terraform/state/terraform-jenkins/lock',
                        'TF_HTTP_UNLOCK_METHOD=DELETE',
                        'TF_HTTP_RETRY_WAIT_MIN=5'
                    ]) {
                        bat 'terraform apply -auto-approve tfplan'
                    }
                }
            }
        }
    }
}
