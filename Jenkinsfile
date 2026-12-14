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

        stage('Verify Linux Tools') {
            steps {
                sh '''
                    set -eu
                    echo "Checking Linux environment..."
                    uname -a
                    java -version
                    git --version
                    docker version
                '''
            }
        }

        stage('Verify Website') {
            steps {
                sh '''
                    test -s app/index.html
                    echo "CloudSphere website file found"
                '''
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t cloudsphere-web:${BUILD_NUMBER} .'
            }
        }

        stage('Verify Docker Image') {
            steps {
                sh 'docker image inspect cloudsphere-web:${BUILD_NUMBER} >/dev/null'
            }
        }

        stage('Deploy Container') {
            steps {
                sh '''
                    docker rm -f cloudsphere-jenkins-container >/dev/null 2>&1 || true

                    docker run -d \
                      --name cloudsphere-jenkins-container \
                      --restart unless-stopped \
                      -p 8082:80 \
                      cloudsphere-web:${BUILD_NUMBER}
                '''
            }
        }

        stage('Verify Deployment') {
            steps {
                sh '''
                    sleep 3
                    curl --fail --silent --show-error http://localhost:8082 >/dev/null
                    echo "CloudSphere deployment HTTP 200 SUCCESS"
                '''
            }
        }

        stage('Verify Container Health') {
            steps {
                sh '''
                    set -eu

                    echo "Waiting for Docker health check..."

                    for i in $(seq 1 12); do
                        HEALTH=$(docker inspect \
                          --format='{{.State.Health.Status}}' \
                          cloudsphere-jenkins-container)

                        echo "Health status: $HEALTH"

                        if [ "$HEALTH" = "healthy" ]; then
                            echo "Docker Container HEALTHY SUCCESS"
                            exit 0
                        fi

                        if [ "$HEALTH" = "unhealthy" ]; then
                            echo "Docker Container is UNHEALTHY"
                            exit 1
                        fi

                        sleep 5
                    done

                    echo "Health check timed out"
                    exit 1
                '''
            }
        }
    }

    post {
        success {
            echo 'CloudSphere Linux CI/CD Pipeline and Deployment completed successfully!'
        }
        failure {
            echo 'CloudSphere Linux CI/CD Pipeline failed. Check console output.'
        }
    }
}
