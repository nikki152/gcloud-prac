# Project create
gcloud projects create my-project-id --name="My Project"
gcloud config set project my-project-id
 
# Billing account link (replace XXXXXX with your billing ID)
gcloud beta billing projects link my-project-id --billing-account=XXXXXX-XXXXXX-XXXXXX
 
# Enable required APIs
gcloud services enable compute.googleapis.com
gcloud services enable storage.googleapis.com
gcloud services enable container.googleapis.com
 
# Custom VPC create
gcloud compute networks create my-vpc --subnet-mode=custom
 
# Subnet create
gcloud compute networks subnets create my-subnet \
    --network=my-vpc \
    --region=asia-south1 \
    --range=10.0.0.0/24
 
# Firewall rules
gcloud compute firewall-rules create allow-ssh \
    --network=my-vpc --allow=tcp:22 --source-ranges=0.0.0.0/0
 
gcloud compute firewall-rules create allow-http \
    --network=my-vpc --allow=tcp:80 --source-ranges=0.0.0.0/0
 
gcloud compute firewall-rules create allow-https \
    --network=my-vpc --allow=tcp:443 --source-ranges=0.0.0.0/0
 
# Compute Engine VM create with startup script
gcloud compute instances create my-vm \
    --zone=asia-south1-a \
    --machine-type=e2-medium \
    --subnet=my-subnet \
    --image-family=ubuntu-2204-lts \
    --image-project=ubuntu-os-cloud \
    --tags=http-server,https-server \
    --metadata=startup-script='#!/bin/bash
      sudo apt update && sudo apt install -y nginx'
 
# Static External IP
gcloud compute addresses create my-vm-ip --region=asia-south1
 
# Cloud Storage bucket
gcloud storage buckets create gs://my-bucket-name \
    --location=asia-south1 \
    --uniform-bucket-level-access
 
# Service Account
gcloud iam service-accounts create my-sa --display-name="My Service Account"
 
# Grant Editor role to Service Account
gcloud projects add-iam-policy-binding my-project-id \
    --member="serviceAccount:my-sa@my-project-id.iam.gserviceaccount.com" \
    --role="roles/editor"
 
