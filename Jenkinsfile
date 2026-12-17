pipeline {
  agent any
  environment {
    IMAGE = 'sharma09/jenkins-demo'
  }
  stages {
    stage('Test') {
      steps { sh 'sh test.sh' }
    }
    stage('Build image') {
      steps { sh 'docker build -t $IMAGE:$BUILD_NUMBER .' }
    }
    stage('Run container') {
      steps { sh sh 'docker run --rm $IMAGE:$BUILD_NUMBER cat /usr/share/nginx/html/index.html' }
    }
    stage('Push image') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'dockerhub',
            usernameVariable: 'DH_USER', passwordVariable: 'DH_PASS')]) {
          sh '''
            echo "$DH_PASS" | docker login -u "$DH_USER" --password-stdin
            docker push $IMAGE:$BUILD_NUMBER
          '''
        }
      }
    }
  }
  post {
    always { sh 'docker logout' }
  }
}
