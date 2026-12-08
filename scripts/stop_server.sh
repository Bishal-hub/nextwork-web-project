#!/bin/bash
# Exit immediately if any command fails
set -e

# Stop Apache HTTPD
sudo systemctl stop httpd.service

# Stop Tomcat
sudo systemctl stop tomcat.service
