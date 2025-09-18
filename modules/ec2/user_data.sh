#!/bin/bash
set -euo pipefail
exec > >(tee /var/log/user-data.log|logger -t user-data -s 2>/dev/console) 2>&1

echo "📦 Updating system and installing required packages..."
apt update -y
apt install -y ansible git python3-pip python3 curl htop

echo "📁 Creating Ansible directory..."
mkdir -p /opt/ansible
cd /opt/ansible

echo "📝 Writing playbook..."
cat > playbook.yml << 'EOF'
---
- name: Configure EC2 instance
  hosts: localhost
  become: yes
  gather_facts: yes
  tasks:

    - name: Update apt cache
      apt:
        update_cache: yes

    - name: Install packages
      apt:
        name:
          - nginx
          - git
          - htop
          - curl
        state: present

    - name: Ensure nginx is enabled and running
      service:
        name: nginx
        state: started
        enabled: true

    - name: Create devops user
      user:
        name: devops
        shell: /bin/bash
        state: present
        create_home: yes

    - name: Create .ssh directory for devops
      file:
        path: /home/devops/.ssh
        state: directory
        owner: devops
        group: devops
        mode: '0700'

    - name: Copy authorized_keys from ubuntu to devops
      copy:
        src: /home/ubuntu/.ssh/authorized_keys
        dest: /home/devops/.ssh/authorized_keys
        owner: devops
        group: devops
        mode: '0600'

    - name: Create custom index.html
      copy:
        dest: /var/www/html/index.html
        content: |
          <!DOCTYPE html>
          <html>
          <head>
              <title>Welcome to {{ ansible_hostname }}</title>
              <style>
                  body {
                      font-family: Arial, sans-serif;
                      margin: 40px;
                      background-color: #f4f4f4;
                  }
                  .container {
                      background-color: white;
                      padding: 20px;
                      border-radius: 8px;
                      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
                  }
                  h1 {
                      color: #333;
                      border-bottom: 2px solid #007acc;
                      padding-bottom: 10px;
                  }
                  .info {
                      background-color: #e7f3ff;
                      padding: 15px;
                      border-radius: 5px;
                      margin: 20px 0;
                  }
              </style>
          </head>
          <body>
              <div class="container">
                  <h1>Hello from {{ ansible_hostname }}!</h1>
                  <div class="info">
                      <p><strong>Server:</strong> {{ ansible_hostname }}</p>
                      <p><strong>Date:</strong> {{ ansible_date_time.date }} {{ ansible_date_time.time }}</p>
                      <p><strong>Status:</strong> Server is running successfully</p>
                  </div>
                  <p>This server was deployed using Terraform and configured with Ansible.</p>
              </div>
          </body>
          </html>

    - name: Set permissions on /var/www/html
      file:
        path: /var/www/html
        owner: www-data
        group: www-data
        mode: '0755'
        recurse: yes

    - name: Reload nginx
      service:
        name: nginx
        state: reloaded
EOF

echo "🚀 Running playbook..."
ansible-playbook playbook.yml | tee /var/log/ansible-playbook.log

echo "✅ Setup complete. You should now see your web server online."
