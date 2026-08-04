pipeline {
    agent {
        label 'Linux1'
    }
    environment {
        // Define your Docker Hub username and repository name
        DOCKER_REPO = 'techwonders/enterprise-demo'
        // Specify the Credential ID created in Jenkins for authentication
        DOCKER_CREDENTIAL_ID = 'dockerhub-creds'
    }
    stages {
        
        stage('Checkout') {
            steps {
                git branch: 'development', credentialsId: 'github-ssh-key', url: 'https://github.com/bmohanbabu/maven-web-application'
            }
        }
        stage('Build Docker Image') {
            steps {
                script {
                    // Builds the image from the Dockerfile in the project root
                    // Tags the image with both 'latest' and the unique build number
                    dockerImage = docker.build("${DOCKER_REPO}:latest", "-f Dockerfile .")
                    dockerImageTag = docker.build("${DOCKER_REPO}:${env.BUILD_ID}")
                }
            }
        }
        
        stage('Push to Registry') {
            steps {
                script {
                    // Authenticates against the default public Docker Hub registry
                    // Uses the stored credentials mask to hide credentials from logs
                    docker.withRegistry('https://index.docker.io/v1/', DOCKER_CREDENTIAL_ID) {
                        dockerImage.push('latest')
                        dockerImage.push("${env.BUILD_ID}")
                    }
                }
            }
        }
        
        stage('Cleanup Local Images') {
            steps {
                // Removes local build artifacts to keep the host agent disk clean
                sh "docker rmi ${DOCKER_REPO}:latest"
                sh "docker rmi ${DOCKER_REPO}:${env.BUILD_ID}"
            }
        }
    }
}
}
