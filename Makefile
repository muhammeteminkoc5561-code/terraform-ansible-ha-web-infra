deploy:
	cd terraform && terraform init && terraform apply -auto-approve
	cd ansible && ansible-playbook site.yml

destroy:
	cd terraform && terraform destroy -auto-approve
