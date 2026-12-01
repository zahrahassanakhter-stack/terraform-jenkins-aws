
pipeline {
    agent any

    tools {
        terraform 'Terraform'
    }

    parameters {
        choice(
            name: 'ACTION',
            choices: ['apply', 'destroy'],
            description: 'Select Terraform action'
        )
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
                    }
                }
            }
        }

        stage('Terraform Apply / Destroy') {
            steps {
                script {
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

                            if (params.ACTION == 'apply') {

                                bat 'terraform plan -out=tfplan'

                                input message: 'Do you want to apply the Terraform configuration?'

                                bat 'terraform apply -auto-approve tfplan'

                            } else if (params.ACTION == 'destroy') {

                                input message: 'Are you sure you want to destroy Terraform resources?'

                                bat 'terraform destroy -auto-approve'
                            }
                        }
                    }
                }
            }
        }
    }
}
