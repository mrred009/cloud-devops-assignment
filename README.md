# Configuration Management with Terraform and Ansible

Assignment: Configuration Management for our Infrastructure using Ansible
Course: Advanced Certification in Cloud Computing and DevOps (Intellipaat)

## Overview

This project uses **Terraform** to create three EC2 instances on AWS in the default subnet. It then uses **Ansible** roles to install software on each one.

- **Terraform** creates the infrastructure (3 EC2 instances).
- **Ansible** configures the instances (Java, Python, MySQL roles).

The control node (Ansible master) is an Ubuntu 24.04 EC2 instance created manually. Terraform and Ansible are both installed on it.

## Software per machine
