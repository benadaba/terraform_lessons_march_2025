#output 
output "public_ip_of_jenkins_instance" {
  value = aws_instance.jenkins.public_ip
}

# output "public_ip_address_of_sonar_instance"{
#   value = aws_instance.sonar.public_ip
# }
