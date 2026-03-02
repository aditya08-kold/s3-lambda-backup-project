#!/bin/bash

tar -czf backup.tar.gz mydata
aws s3 cp backup.tar.gz s3://aditya-s3-backup-2026/raw/
rm backup.tar.gz
