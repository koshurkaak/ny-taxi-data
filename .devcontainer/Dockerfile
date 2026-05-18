FROM mcr.microsoft.com/devcontainers/python:1-3.11-bullseye

# Remove problematic Yarn repository that has GPG key issues
RUN rm -f /etc/apt/sources.list.d/yarn.list

# Install minimal system dependencies for EDA work
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    cmake \
    curl \
    wget \
    git \
    vim \
    nano \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install git-lfs for handling large files in Git repositories
RUN curl -s https://packagecloud.io/install/repositories/github/git-lfs/script.deb.sh | bash && \
    apt-get install -y git-lfs && \
    git lfs install

# Upgrade pip, setuptools, and wheel
RUN pip install --upgrade pip setuptools wheel

# Copy requirements.txt and install Python dependencies
COPY requirements.txt .
RUN pip install -r requirements.txt

# Jupyter Extensions
RUN jupyter nbextension enable --py widgetsnbextension 2>&1 || true

# Cleanup
RUN pip cache purge

# Set working directory
WORKDIR /workspace

# Expose Jupyter port
EXPOSE 8888

CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--allow-root", "--no-browser"]
