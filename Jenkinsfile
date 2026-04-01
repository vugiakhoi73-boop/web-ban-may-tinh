pipeline {
    agent any
    environment {
        // Thay 'vugiakhoi' bằng username Docker Hub thật của bạn
        DOCKER_IMAGE = "vugiakhoi73boop/website-banmaytinh:latest"
    }
    stages {
        stage('1. Lay Code tu GitHub') {
    steps {
        // Sửa lại đúng link repo của bạn và thêm credentialsId
        git branch: 'main', 
            credentialsId: 'github-token-id', 
            url: 'https://github.com/vugiakhoi73-boop/web-ban-may-tinh.git'
    }
}
        stage('2. Build & Push Docker Image') {
            steps {
                script {
                    // Build image từ Dockerfile đã tạo ở trên
                    sh "docker build -t ${DOCKER_IMAGE} ."
                    
                    // Login và Push lên Docker Hub bằng Credentials đã tạo ở bước trước
                    withCredentials([usernamePassword(credentialsId: 'github-token-id', passwordVariable: 'PASS', usernameVariable: 'USER')]) {
                        sh "echo $PASS | docker login -u $USER --password-stdin"
                        sh "docker push ${DOCKER_IMAGE}"
                    }
                }
            }
        }
        stage('3. Deploy sang Web Server') {
            steps {
                // Sử dụng SSH Key đã dán vào Jenkins ở bước trước
                sshagent(['ssh-web-server']) {
                    sh """
                    ssh -o StrictHostKeyChecking=no root@192.168.174.163 "
                        docker pull ${DOCKER_IMAGE}
                        docker stop web-app || true
                        docker rm web-app || true
                        docker run -d --name web-app -p 80:80 ${DOCKER_IMAGE}
                    "
                    """
                }
            }
        }
    }
}
