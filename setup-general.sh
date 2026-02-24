#!/bin/bash

set -e  # stop on error

ENV_NAME="pytorch-2.3.0-env"
ENV_FILE="environment.yml"
CONDA_DIR="$HOME/miniconda3"

echo "===== Checking for Conda ====="

if command -v conda &> /dev/null
then
    echo "Conda already installed."
else
    echo "Conda not found. Installing Miniconda..."

    wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -O miniconda.sh

    bash miniconda.sh -b -p $CONDA_DIR
    rm miniconda.sh

    echo "Initializing Conda..."
    $CONDA_DIR/bin/conda init bash
fi

# Reload shell config
source ~/.bashrc

echo "===== Updating Conda ====="
conda update -n base -c defaults conda -y

echo "===== Creating Environment ====="

if [ -f "$ENV_FILE" ]; then
    conda env create -f $ENV_FILE || echo "Environment may already exist."
else
    echo "ERROR: $ENV_FILE not found!"
    exit 1
fi

echo "===== Activating Environment ====="
conda activate $ENV_NAME

echo "===== Environment Info ====="
conda info --envs

echo "===== Installation Complete ====="