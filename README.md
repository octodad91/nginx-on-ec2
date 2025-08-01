## NGINX on AWS EC2 with Terraform + Docker

This is a simple DevOps project that provisions an AWS EC2 instance using Terraform, 
installs Docker via user-data, and runs a basic NGINX web server that serves a static HTML page.


---


# Stack


- AWS EC2 (t2.micro, Amazon Linux)
- Terraform (Infrastructure as Code)
- Docker
- NGINX (in container)
- Shell script (user_data)



---

## Project Structure


nginx-on-ec2/
├── infra/ # Terraform config
│ ├── main.tf
│ ├── outputs.tf
│ ├── variables.tf
│ └── userdata.sh
├── app/
│ └── index.html
└── README.md


---


# Result

Once deployed, visit the EC2 instance's public IP in your browser: 
http://<your-public-ip>

You should see:
Hello from EC2 via Docker NGINX!


---

## Deployment

1. Clone the repo
2. Make sure you have a valid AWS CLI session (`aws configure`)
3. Create a keypair:
   ```bash
   ssh-keygen -t rsa -b 2048 -f ~/.ssh/id_rsa
4. Run Terraform
   ```bash
   cd infra
   terraform init
   terraform apply -auto-approve
5. Find the public IP in the output or with:
   ```bash
   terraform output


---

TODO / Roadmap

[ ] Replace default NGINX with custom Dockerfile
[ ] Add CI/CD via GitHub Action
[ ] Enable HTTPS with Let's Encrypt
[ ] Add log aggregation and metrics


Note
Make sure your security group allows inbound HTTP (port 80) and SSH (port 22) from 0.0.0.0/0 (for testing only).


---

## License

MIT
