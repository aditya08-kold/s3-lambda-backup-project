# 🚀 AWS S3 + Lambda Backup Automation Project

## 📌 Project Overview
This project demonstrates an event-driven backup automation system using AWS services.

An EC2 instance creates a compressed backup file and uploads it to an S3 bucket.  
An AWS Lambda function is automatically triggered when the file is uploaded.  
The Lambda function moves the file from the `raw/` folder to the `processed/` folder.

This simulates a real-world automated backup workflow used in production systems.

---

## 🏗 Architecture

EC2 (Backup Script) 
        ↓
S3 Bucket (raw/)
        ↓ (Event Trigger)
AWS Lambda
        ↓
S3 Bucket (processed/)

---

## ⚙️ Services Used

- Amazon EC2
- Amazon S3
- AWS Lambda
- IAM Roles & Policies
- CloudWatch Logs
- Git & GitHub

---

## 📂 Project Structure

```
s3-lambda-backup-project/
│
├── backup.sh              # Script to create and upload backup
├── lambda_function.py     # Lambda function to move files
├── mydata/                # Sample data folder
└── README.md
```

---

## 🔧 How It Works

### 1️⃣ Backup Creation (EC2)

The script:

```
tar -czf backup.tar.gz mydata
aws s3 cp backup.tar.gz s3://your-bucket-name/raw/
```

This creates a compressed archive and uploads it to S3.

---

### 2️⃣ Automatic Trigger (S3 Event)

When a file is uploaded to the `raw/` folder, S3 triggers the Lambda function.

---

### 3️⃣ File Processing (Lambda)

The Lambda function:

- Copies the file to `processed/`
- Deletes it from `raw/`
- Logs activity in CloudWatch

---

## 🎯 Key DevOps Concepts Demonstrated

- Event-driven architecture
- Infrastructure automation
- Backup strategy
- AWS service integration
- Serverless computing
- Logging & monitoring

---

## 🚀 Real-World Use Case

This architecture can be extended to:

- Website backups
- Database backups
- Log processing
- File validation pipelines
- Cross-region backup replication

---

## 👨‍💻 Author

Aditya Sawant  
Cloud & DevOps Enthusiast
