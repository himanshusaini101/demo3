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
                echo 'Building application...'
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
                bat 'echo Deployed Build #%BUILD_NUMBER% from branch b1'
            }
        }
    }
}
