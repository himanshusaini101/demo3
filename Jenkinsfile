pipeline {
    agent any

    triggers {
        pollSCM('H/2 * * * *')
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Checking out source code from branch b1...'
                checkout scm
            }
        }

        stage('Build') {
            steps {
                echo 'Building Jenkins application...'
                bat 'echo 5 | "C:\\Users\\himan\\AppData\\Local\\Python\\bin\\python.exe" 1.py'
            }
        }

        stage('Test') {
            steps {
                echo 'Running automated tests...'
                bat '"C:\\Users\\himan\\AppData\\Local\\Python\\bin\\python.exe" --version'
                bat 'dir'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying build artifact successfully...'
            }
        }
        stage("Docker Deploy") {
            steps {
                echo 'Deploying Docker image...'
                bat 'docker build -t myapp:latest .'
                echo 'Removing any existing Docker container...'
                bat 'docker rm -f myapp || echo "No existing container to remove."'
                echo 'Running Docker container...'
                bat 'docker run -d -p 8080:8080 myapp:latest'
                echo 'Docker image deployed successfully.'
            }
        }
    }
}
