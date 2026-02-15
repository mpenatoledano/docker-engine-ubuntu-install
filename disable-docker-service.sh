#!/bin/bash

# Configure Docker to start on boot with systemd
#sudo systemctl enable docker.service
#sudo systemctl enable containerd.service

# Disable Docker service
sudo systemctl disable docker.service
sudo systemctl disable containerd.service