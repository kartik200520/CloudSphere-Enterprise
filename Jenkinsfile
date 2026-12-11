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

        stage('Deploy Container') {
            steps {
                bat '''
                    "C:/Users/Admin/AppData/Local/Programs/DockerDesktop/resources/bin/docker.exe" rm -f cloudsphere-jenkins-container >NUL 2>&1 & "C:/Users/Admin/AppData/Local/Programs/DockerDesktop/resources/bin/docker.exe" run -d --name cloudsphere-jenkins-container --restart unless-stopped -p 8082:80 cloudsphere-web:%BUILD_NUMBER%
                '''
            }
        }

        stage('Verify Deployment') {
            steps {
                bat '''
                    powershell -NoProfile -Command "Start-Sleep -Seconds 3; $response = Invoke-WebRequest -UseBasicParsing http://localhost:8082; if ($response.StatusCode -ne 200) { exit 1 }; Write-Host 'CloudSphere deployment HTTP 200 SUCCESS'"
                '''
            }
        }
    }

    post {
        success {
            echo 'CloudSphere CI/CD Pipeline and Deployment completed successfully!'
        }
        failure {
            echo 'CloudSphere CI/CD Pipeline failed. Check console output.'
        }
    }
}