resource "aws_instance" "Mgmt_Server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  subnet_id = aws_subnet.subnet_1.id
  associate_public_ip_address = true
  availability_zone = "ap-south-1a"
  vpc_security_group_ids = [aws_security_group.sg.id]
  key_name = "practice-26"

user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y nginx
              systemctl start nginx
              systemctl enable nginx
              apt install -y wget curl bash-completion
              echo "Welcome to Kubernetes Cluster" > /var/www/html/index.html


              
              cd /usr/local/bin && \
              wget https://github.com/kubernetes/kops/releases/download/v1.33.1/kops-linux-amd64 && \
              mv kops-linux-amd64 kops && \
              chmod +x kops && \
              curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl" && \
              chmod +x kubectl 

              echo '
                ##K8S environment variables


                export CLUSTER_NAME=rameshtrain.xyz
                export AWS_REGION=ap-south-1
                export NAME=rameshtrain.xyz
                export KOPS_STATE_STORE=s3://rameshk33550
                export KUBE_EDITOR=nano


                # enable bash-completion (must be before kubectl completion)
                [[ $PS1 && -f /usr/share/bash-completion/bash_completion ]] && \
                    . /usr/share/bash-completion/bash_completion

                # kubectl shortcuts + completion
                source <(kubectl completion bash)
                alias ku=kubectl
                complete -F __start_kubectl ku' >> ~/.bashrc


                ## Install k9s
                cd /usr/local/bin && \
                wget https://github.com/derailed/k9s/releases/download/v0.50.18/k9s_Linux_amd64.tar.gz && \
                tar -xvf k9s* && \
                wget https://github.com/ahmetb/kubectx/releases/download/v0.10.0/kubens_v0.10.0_linux_x86_64.tar.gz && \
                tar -xvf kubens* && \
                chmod +x k9s kubens

              EOF
  tags = {
    Name = "Mgmt_Server"
  }
}

data "aws_ami" "ubuntu" {

    most_recent = true
    
    owners = ["099720109477"] 

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
  
}