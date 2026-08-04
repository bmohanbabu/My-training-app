pipeline {
    agent any
   tools {
     maven 'Maven-3.9.16'   
    }
    environment {
        TOMCAT_USER = 'Mohan'
        TOMCAT_SERVER = '3.108.184.208' 
        WAR_NAME = 'maven-web-application.war'
    }
    stages {
        stage('Checkout') {
            steps {
                git branch: 'main', credentialsId: 'Github', url: 'https://github.com/bmohanbabu/My-training-app'
            }
        }
        stage('Build') {
            steps {
            

                // Run the build on a Unix agent. You must have Maven installed.
                sh 'mvn clean package'
            }
    }
       stage('Tomcat Deployment') {
       steps {
           sh 'sudo cp target/*.war /opt/tomcat-9/webapps'
       }
}
}
}
