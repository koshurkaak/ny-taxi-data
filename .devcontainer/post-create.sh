#!/bin/bash

# Post-create script for ML/DL/MLOps Dev Container

set -e

echo "🚀 Setting up ML/DL Development Environment..."

# Create project directories
echo "📁 Creating project structure..."
mkdir -p data/{raw,processed,external}
mkdir -p notebooks
mkdir -p src/{models,utils,data,pipelines}
mkdir -p tests
mkdir -p configs
mkdir -p logs
mkdir -p models
mkdir -p results
mkdir -p reports/{figures,tables}
mkdir -p docker
mkdir -p .vscode

# Create .gitignore if it doesn't exist
if [ ! -f .gitignore ]; then
    cat > .gitignore << 'EOF'
# Byte-compiled / optimized / DLL files
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
build/
develop-eggs/
dist/
downloads/
eggs/
.eggs/
lib/
lib64/
parts/
sdist/
var/
wheels/
pip-wheel-metadata/
share/python-wheels/
*.egg-info/
.installed.cfg
*.egg
MANIFEST

# Virtual environments
venv/
ENV/
env/
.venv

# IDE
.vscode/
.idea/
*.swp
*.swo
*~
.DS_Store

# Data
data/raw/
data/processed/
data/external/
*.csv
*.xlsx
*.xls
*.parquet
*.feather
*.h5
*.hdf5

# Models
models/
*.pkl
*.pickle
*.joblib
*.pth
*.pt
*.tf
*.keras

# MLflow
mlruns/
.mlflow/
mlruns

# DVC
.dvc/
.dvc.lock

# Jupyter
.ipynb_checkpoints/
*.ipynb_checkpoints
.jupyter/

# Logs
logs/
*.log

# Results
results/
outputs/

# Weights & Biases
wandb/

# Environment variables
.env
.env.local
.env.*.local

# OS files
.DS_Store
Thumbs.db

# Python
*.pyc
*.pyo

# Testing
.pytest_cache/
.coverage
htmlcov/

# Temp files
*.tmp
*.temp
EOF
fi

# Create README.md
if [ ! -f README.md ]; then
    cat > README.md << 'EOF'
# ML/DL/MLOps/Agentic AI Project

A comprehensive development environment for machine learning, deep learning, MLOps, and agentic AI development.

## 🚀 Quick Start

### Using VS Code Dev Container
1. Open this folder in VS Code
2. Install the "Dev Containers" extension
3. Click "Reopen in Container" when prompted
4. Wait for the container to build (first time takes ~10-15 minutes)
5. Start coding!

### Manual Setup
```bash
pip install -r requirements.txt
jupyter lab
```

## 📁 Project Structure

```
├── data/                 # Data storage
│   ├── raw/             # Original, immutable data
│   ├── processed/       # Transformed data
│   └── external/        # Data from external sources
├── notebooks/           # Jupyter notebooks
├── src/                 # Source code
│   ├── models/         # Model definitions
│   ├── utils/          # Utility functions
│   ├── data/           # Data loading and preprocessing
│   └── pipelines/      # ML pipelines
├── tests/              # Unit tests
├── configs/            # Configuration files
├── models/             # Trained model artifacts
├── results/            # Experiment results
├── logs/               # Application logs
└── reports/            # Generated reports, figures, tables
```

## 🛠️ Available Tools

### ML/DL Frameworks
- PyTorch & TensorFlow/Keras
- JAX
- Scikit-learn
- XGBoost, LightGBM

### MLOps Tools
- MLflow - Experiment tracking
- Weights & Biases - Model monitoring
- DVC - Data versioning
- Optuna - Hyperparameter optimization

### Agentic AI
- LangChain
- LLaMA Index
- CrewAI
- AutoGen
- OpenAI, Anthropic clients

### Data Tools
- Pandas, Polars, Dask
- SQL databases support
- Apache Spark

### Visualization
- Matplotlib, Seaborn, Plotly
- Streamlit & Gradio for dashboards
- TensorBoard for training visualization

## 📚 Jupyter Notebooks

Start Jupyter Lab:
```bash
jupyter lab
```

Access at `http://localhost:8888`

## 🧪 Testing

```bash
pytest tests/
pytest --cov=src tests/  # With coverage
```

## 🔧 Configuration

Edit `configs/` directory for experiment configurations (YAML/TOML/JSON).

## 🚀 Deployment

See `docker/` for containerization examples.

### FastAPI Example
```bash
uvicorn src.api:app --reload
```

### Streamlit Example
```bash
streamlit run notebooks/app.py
```

## 📝 Environment Variables

Create a `.env` file:
```
API_KEY=your_key
MODEL_PATH=models/model.pkl
DATA_PATH=data/processed/
```

## 🎓 Learning Path

This environment is set up for:
1. **Deep Learning**: PyTorch, TensorFlow tutorials
2. **MLOps**: Model tracking, versioning, deployment
3. **Agentic AI**: LangChain, AutoGen for autonomous agents
4. **Data Engineering**: PySpark, dask for large-scale data

## 📖 Resources

- [PyTorch Docs](https://pytorch.org/docs)
- [TensorFlow Docs](https://www.tensorflow.org/docs)
- [MLflow Docs](https://mlflow.org/docs)
- [LangChain Docs](https://python.langchain.com)

## 📞 Support

For issues or questions, check the specific tool's documentation.
EOF
fi

# Create requirements.txt
if [ ! -f requirements.txt ]; then
    cat > requirements.txt << 'EOF'
# Core Scientific Computing
numpy==1.24.3
pandas==2.0.3
scipy==1.11.1
scikit-learn==1.3.0
polars==0.18.8
dask==2023.9.2
pyarrow==12.0.1

# Deep Learning
torch==2.0.1
torchvision==0.15.2
torchaudio==2.0.2
tensorflow==2.13.0
jax==0.4.11

# Jupyter
jupyter==1.0.0
jupyterlab==4.0.4
ipywidgets==8.1.0
jupytext==1.14.7

# Visualization
matplotlib==3.7.2
seaborn==0.12.2
plotly==5.16.1
altair==5.0.1

# MLOps
mlflow==2.7.0
wandb==0.15.8
dvc==3.25.1
optuna==3.14.0
hydra-core==1.3.3

# Agentic AI & LLM
langchain==0.0.296
openai==0.27.8
anthropic==0.7.1
crewai==0.1.0
transformers==4.32.0
sentence-transformers==2.2.2

# NLP
nltk==3.8.1
spacy==3.6.1

# Web & APIs
fastapi==0.103.0
flask==2.3.3
streamlit==1.27.0
gradio==3.41.2

# Development
pytest==7.4.0
black==23.9.1
ruff==0.0.290
mypy==1.5.0
python-dotenv==1.0.0
EOF
fi

# Create .vscode settings
cat > .vscode/settings.json << 'EOF'
{
    "python.defaultInterpreterPath": "/usr/local/bin/python",
    "python.linting.enabled": true,
    "python.linting.ruffEnabled": true,
    "python.formatting.provider": "black",
    "[python]": {
        "editor.formatOnSave": true,
        "editor.defaultFormatter": "ms-python.python",
        "editor.codeActionsOnSave": {
            "source.organizeImports": "explicit"
        }
    },
    "jupyter.notebookFileRoot": "${workspaceFolder}",
    "files.exclude": {
        "**/__pycache__": true,
        "**/*.pyc": true,
        "**/.pytest_cache": true,
        "**/.DS_Store": true
    },
    "search.exclude": {
        "**/__pycache__": true,
        "**/venv": true,
        "**/node_modules": true
    }
}
EOF

# Create VS Code launch configuration
cat > .vscode/launch.json << 'EOF'
{
    "version": "0.2.0",
    "configurations": [
        {
            "name": "Python: Current File",
            "type": "python",
            "request": "launch",
            "program": "${file}",
            "console": "integratedTerminal"
        },
        {
            "name": "Python: Module",
            "type": "python",
            "request": "launch",
            "module": "enter-your-module-name",
            "console": "integratedTerminal"
        },
        {
            "name": "Python: FastAPI",
            "type": "python",
            "request": "launch",
            "module": "uvicorn",
            "args": [
                "src.api:app",
                "--reload"
            ],
            "jinja": true,
            "console": "integratedTerminal"
        }
    ]
}
EOF

# Create initial config file
mkdir -p configs
cat > configs/config.yaml << 'EOF'
# Configuration template for your ML project

project:
  name: "ml-project"
  version: "1.0.0"
  seed: 42

data:
  path: "data/processed/"
  train_split: 0.8
  val_split: 0.1
  test_split: 0.1

model:
  name: "model_v1"
  type: "neural_network"
  
training:
  epochs: 100
  batch_size: 32
  learning_rate: 0.001
  optimizer: "adam"
  
logging:
  level: "INFO"
  dir: "logs/"
EOF

# Create a sample Python utility file
mkdir -p src/utils
cat > src/utils/__init__.py << 'EOF'
"""Utility functions for the project."""
EOF

cat > src/utils/logger.py << 'EOF'
"""Logging utilities."""
import logging
from pathlib import Path

def setup_logger(name: str, log_dir: str = "logs"):
    """Set up a logger."""
    Path(log_dir).mkdir(exist_ok=True)
    logger = logging.getLogger(name)
    logger.setLevel(logging.INFO)
    
    handler = logging.FileHandler(f"{log_dir}/{name}.log")
    formatter = logging.Formatter(
        '%(asctime)s - %(name)s - %(levelname)s - %(message)s'
    )
    handler.setFormatter(formatter)
    logger.addHandler(handler)
    
    return logger
EOF

# git lfs pull
if command -v git-lfs &> /dev/null; then
    echo "🔄 Pulling large files with Git LFS..."
    git lfs pull
fi

echo "✅ Environment setup complete!"
echo ""
echo "📚 Next steps:"
echo "1. Start Jupyter Lab: jupyter lab"
echo "2. Create notebooks in the notebooks/ directory"
echo "3. Put your source code in src/"
echo "4. Store data in data/ directory"
echo ""
echo "🎉 Happy learning!"
