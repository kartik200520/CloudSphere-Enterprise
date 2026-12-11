pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    stages {
        stage('Checkout Source') {
            steps {
                checkout scm
            }
        }

        stage('Verify Git') {
            steps {
                bat 'git --version'
            }
        }

        stage('Verify Docker') {
            steps {
                bat '"C:/Users/Admin/AppData/Local/Programs/DockerDesktop/resources/bin/docker.exe" version'
            }
        }

        stage('Verify Website') {
            steps {
                bat 'if exist app\\index.html (echo CloudSphere website file found) else (echo Website file missing & exit /b 1)'
            }
        }

        stage('Build Docker Image') {
            steps {
                bat '"C:/Users/Admin/AppData/Local/Programs/DockerDesktop/resources/bin/docker.exe" build -t cloudsphere-web:%BUILD_NUMBER% .'
            }
        }

        stage('Verify Docker Image') {
            steps {
                bat '"C:/Users/Admin/AppData/Local/Programs/DockerDesktop/resources/bin/docker.exe" image inspect cloudsphere-web:%BUILD_NUMBER%'
            }
        }
    }

    post {
        success {
            echo 'CloudSphere CI Pipeline completed successfully!'
        }
        failure {
            echo 'CloudSphere CI Pipeline failed. Check console output.'
        }
    }
}