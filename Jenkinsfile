pipeline {
  agent any
  stages {
    stage('Test') {
      steps { sh 'sh test.sh' }
    }
    stage('Build image') {
      steps { sh 'docker build -t jenkins-demo:$BUILD_NUMBER .' }
    }
    stage('Run container') {
      steps { sh 'docker run --rm jenkins-demo:$BUILD_NUMBER' }
    }
  }
}
