#!/bin/bash

echo "Running OpenSearch deployment with Ansible..."
echo

# Install required roles
echo "Installing Ansible roles..."
ansible-galaxy install -r requirements.yml

echo
echo "Running deployment playbook..."
ansible-playbook site.yml

echo
echo "Deployment complete!"
echo "Access OpenSearch at http://localhost:9200"
echo "Access OpenSearch Dashboards at http://localhost:5601"
read -p "Press any key to continue..."

