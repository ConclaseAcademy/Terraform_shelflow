output "public_ip" {
  description = "Static public IP of shelflow EC2"
  value       = aws_eip.ec2_eip.public_ip
}

output "instance_id" {
  description = "EC2 ID"
  value       = aws_instance.main.id
}

output "key_file" {
  description = "Where your key file is saved"
  value       = local_file.pem_key.filename
}

output "ssh_command" {
  description = "How to connect to shelflow"
  value       = "ssh -i ${local_file.pem_key.filename} ubuntu@${aws_eip.ec2_eip.public_ip}"
}
