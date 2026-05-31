#!/bin/bash
exec > >(tee -a install.log) 2>&1
sudo apt update

if command -v docker >/dev/null 2>&1; then
    echo "Docker встановлений"
else
    echo "Docker не встановлений"
    sudo apt install docker.io -y
fi

if command -v python3 >/dev/null 2>&1; then
    echo "Python встановлений"
    vers_python=$(python3 --version)
    python_version=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
    echo "Python version: $python_version"

    if python3 -c 'import sys; exit(0 if sys.version_info >= (3, 9) else 1)'; then
        echo "Python >= 3.9 OK"
    else
        echo "Python версія нижче 3.9"
        sudo apt install python3 -y
    fi
else
    echo "Python  не встановлений"
    sudo apt install python3 -y
fi

if command -v pip3 >/dev/null 2>&1; then
    echo "Pip встановлений"
else
    echo "Pip не встановлений"
    sudo apt install python3-pip -y
fi

if docker compose version >/dev/null 2>&1; then
    echo "Docker Compose встановлений"
else
    echo "Docker Compose не встановлений"
    sudo apt install docker-compose-plugin -y
fi

if python3 -c "import torch" >/dev/null 2>&1; then
    echo "torch встановлений"
else
    echo "torch не встановлений"
    pip3 install torch
fi

if python3 -c "import torchvision" >/dev/null 2>&1; then
    echo "torchvision встановлений"
else
    echo "torchvision не встановлений"
    pip3 install torchvision
fi

if python3 -c "from PIL import Image" >/dev/null 2>&1; then
    echo "pillow встановлений"
else
    echo "pillow не встановлений"
    pip3 install pillow
fi

if python3 -c "import django" >/dev/null 2>&1; then
    echo "django встановлений"
else
    echo "django не встановлений"
    pip3 install django
fi

