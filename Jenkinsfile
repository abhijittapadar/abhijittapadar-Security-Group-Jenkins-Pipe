
pipeline {

    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    environment {
        PATH = "C:\\terraform_1.16.0;${env.PATH}"
        AWS_ACCESS_KEY_ID = credentials('aws-access-key')
        AWS_SECRET_ACCESS_KEY = credentials('aws-secret-key')
        AWS_DEFAULT_REGION = 'ap-south-1'
        TF_IN_AUTOMATION = 'true'
    }

    stages {

        stage('Git Checkout') {
            steps {
                echo 'Downloading Terraform code from GitHub'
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
                dir('security-group-only') {
                    bat 'terraform init -input=false'
                }
            }
        }

         stage('Terraform Format') {
            steps {
                dir('security-group-only') {
                    bat 'terraform fmt'
                }
            }
        }

        stage('Terraform Validate') {
            steps {
                dir('security-group-only') {
                    bat 'terraform validate'
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir('security-group-only') {
                    bat 'terraform plan -input=false -out=tfplan'
                }
            }
        }

        stage('Approval') {
            steps {
                input message: 'Do you want to create the AWS Security Group?',
                      ok: 'Create Security Group'
            }
        }

        stage('Terraform Apply') {
            steps {
                dir('security-group-only') {
                    bat 'terraform apply -input=false -auto-approve tfplan'
                }
            }
        }

        stage('Terraform Output') {
            steps {
                dir('security-group-only') {
                    bat 'terraform output'
                }
            }
        }
    }

    post {
        success {
            echo 'AWS Security Group created successfully!'
        }

        failure {
            echo 'Terraform pipeline failed. Check Jenkins console output.'
        }

        always {
            echo 'Pipeline execution completed.'
        }
    }
}
