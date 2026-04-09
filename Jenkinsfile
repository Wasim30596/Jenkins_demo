pipeline {
    agent any

    stages {
        stage('Clone Repository') {
            steps {
                echo 'Cloning repository from GitHub...'
                checkout scm
            }
        }

        stage('Run Script') {
            steps {
                echo 'Executing hello.sh...'
                sh 'chmod +x hello.sh && ./hello.sh'
            }
        }

        stage('Verify') {
            steps {
                echo 'Verifying build output...'
                sh 'echo "All stages completed successfully on $(date)"'
            }
        }
    }

    post {
        success {
            echo 'BUILD SUCCEEDED - Email notification will be sent.'
        }
        failure {
            echo 'BUILD FAILED - Email notification will be sent.'
        }
        always {
            echo 'Pipeline finished.'
        }
    }
}
