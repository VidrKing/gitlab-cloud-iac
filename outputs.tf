//Чисто для галочки
output "internal_ip_address_vm_gl01" {
  value = yandex_compute_instance.gl[0].network_interface.0.ip_address
}

output "external_ip_address_vm_gl01" {
  value = yandex_compute_instance.gl[0].network_interface.0.nat_ip_address
}

output "subnet-git-a" {
  value = yandex_vpc_subnet.default[0].id
}

output "gitlab_deployment_instructions" {
  value = <<-EOT
  Для развертывания GitLab выполните:
  1. Перейдите в директорию Ansible проекта: cd ${path.module}/ansible
  2. Запустите playbook: 
     ansible-playbook playbook-gitlab.yml
  EOT
}

output "gitlab_runner_deployment_instructions" {
  value = <<-EOT
  Для развертывания GitLab Runner:
  1. Получите registration token из GitLab (Settings -> CI/CD -> Runners)
  2. Перейдите в директорию проекта: cd ${path.module}
  3. Запустите playbook с токеном:
     ansible-playbook runner-gitlab.yml --extra-vars "registration_token=ВАШ_ТОКЕН"
  EOT
}