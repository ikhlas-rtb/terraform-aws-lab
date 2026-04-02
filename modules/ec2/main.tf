resource "aws_instance" "web" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = var.key_name != "" ? var.key_name : null

  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl start httpd
    systemctl enable httpd
    cat > /var/www/html/index.html << 'HTML'
    <!DOCTYPE html>
    <html lang="en">
    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>Terraform AWS Lab</title>
      <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #0f172a; color: #e2e8f0; min-height: 100vh; }
        header { background: linear-gradient(135deg, #1e3a5f, #0f172a); padding: 40px 20px; text-align: center; border-bottom: 1px solid #1e40af; }
        header h1 { font-size: 2rem; color: #60a5fa; margin-bottom: 8px; }
        header p { color: #94a3b8; font-size: 1rem; }
        .badge { display: inline-block; background: #166534; color: #86efac; padding: 4px 12px; border-radius: 20px; font-size: 0.75rem; margin-top: 10px; }
        .container { max-width: 900px; margin: 40px auto; padding: 0 20px; }
        .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; margin-bottom: 40px; }
        .card { background: #1e293b; border: 1px solid #334155; border-radius: 12px; padding: 24px; }
        .card h3 { color: #60a5fa; margin-bottom: 16px; font-size: 0.9rem; text-transform: uppercase; letter-spacing: 1px; }
        .resource { display: flex; justify-content: space-between; align-items: center; padding: 8px 0; border-bottom: 1px solid #334155; font-size: 0.875rem; }
        .resource:last-child { border-bottom: none; }
        .resource span { color: #94a3b8; }
        .resource strong { color: #e2e8f0; }
        .status { color: #86efac; font-weight: bold; }
        .stack { margin-bottom: 40px; }
        .stack h2 { color: #e2e8f0; margin-bottom: 20px; font-size: 1.25rem; }
        .tags { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 16px; }
        .tag { background: #1e3a5f; color: #93c5fd; padding: 6px 14px; border-radius: 20px; font-size: 0.8rem; border: 1px solid #1e40af; }
        footer { text-align: center; padding: 30px; color: #475569; font-size: 0.8rem; border-top: 1px solid #1e293b; }
        footer a { color: #60a5fa; text-decoration: none; }
      </style>
    </head>
    <body>
      <header>
        <h1>Terraform AWS Infrastructure Lab</h1>
        <p>Production-style AWS environment deployed entirely through Infrastructure as Code</p>
        <span class="badge">LIVE — Deployed with Terraform</span>
      </header>

      <div class="container">
        <div class="stack">
          <h2>Deployed Resources</h2>
          <div class="grid">
            <div class="card">
              <h3>Network</h3>
              <div class="resource"><span>VPC</span><strong>10.0.0.0/16</strong></div>
              <div class="resource"><span>Public Subnet</span><strong>10.0.1.0/24</strong></div>
              <div class="resource"><span>Private Subnet</span><strong>10.0.2.0/24</strong></div>
              <div class="resource"><span>Internet Gateway</span><strong class="status">Active</strong></div>
              <div class="resource"><span>Route Table</span><strong class="status">Configured</strong></div>
            </div>
            <div class="card">
              <h3>Compute</h3>
              <div class="resource"><span>Instance Type</span><strong>t2.micro</strong></div>
              <div class="resource"><span>OS</span><strong>Amazon Linux 2023</strong></div>
              <div class="resource"><span>Web Server</span><strong>Apache HTTPD</strong></div>
              <div class="resource"><span>State</span><strong class="status">Running</strong></div>
              <div class="resource"><span>Provisioned via</span><strong>user_data</strong></div>
            </div>
            <div class="card">
              <h3>Security</h3>
              <div class="resource"><span>Web SG</span><strong>HTTP/HTTPS/SSH</strong></div>
              <div class="resource"><span>Private SG</span><strong>Internal only</strong></div>
              <div class="resource"><span>SSH Access</span><strong>IP-restricted</strong></div>
              <div class="resource"><span>Egress</span><strong>Controlled</strong></div>
            </div>
            <div class="card">
              <h3>IaC & CI/CD</h3>
              <div class="resource"><span>Tool</span><strong>Terraform 1.x</strong></div>
              <div class="resource"><span>Remote State</span><strong>S3 Backend</strong></div>
              <div class="resource"><span>Modules</span><strong>VPC / EC2 / SG</strong></div>
              <div class="resource"><span>CI Pipeline</span><strong>GitHub Actions</strong></div>
              <div class="resource"><span>Checks</span><strong>fmt / validate / plan</strong></div>
            </div>
          </div>
        </div>

        <div class="stack">
          <h2>Tech Stack</h2>
          <div class="tags">
            <span class="tag">Terraform</span>
            <span class="tag">AWS VPC</span>
            <span class="tag">AWS EC2</span>
            <span class="tag">Security Groups</span>
            <span class="tag">Infrastructure as Code</span>
            <span class="tag">GitHub Actions</span>
            <span class="tag">S3 Remote State</span>
            <span class="tag">Terraform Modules</span>
            <span class="tag">Network Segmentation</span>
            <span class="tag">Cloud Architecture</span>
          </div>
        </div>
      </div>

      <footer>
        Built by <a href="https://github.com/ikhlas-rtb" target="_blank">Ikhlas Retbi</a> &mdash;
        <a href="https://github.com/ikhlas-rtb/terraform-aws-lab" target="_blank">View on GitHub</a>
      </footer>
    </body>
    </html>
    HTML
  EOF

  tags = {
    Name    = "${var.project_name}-web-server"
    Project = var.project_name
  }
}
