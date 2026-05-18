# NYC Taxi Data Analysis

A learning project for exploratory data analysis (EDA) of New York City yellow taxi data in 2023.

## Overview

Comprehensive EDA and analysis of NYC yellow taxi trip records to uncover operational insights including temporal patterns, geographic trends, pricing strategies, and passenger behavior. The analysis aims to inform taxi operation optimization decisions.

## Project Structure

- **`nyc_taxi_analysis.ipynb`** - Main analysis notebook with complete EDA workflow
- **`source/`** - Raw data files (2023 monthly trip records and taxi zone shapefiles)
- **`figures/`** - Generated visualizations and analysis outputs
- **`requirements.txt`** - Python dependencies

## Development Setup

This project includes a **Dev Container** for consistent development environment. To use it:

1. **With VS Code**: Install the "Dev Containers" extension and open the workspace in a container
2. **Manual setup**: `pip install -r requirements.txt` and `git lfs pull`

The dev container includes Jupyter Lab, data science libraries, and visualization tools pre-configured.

## Data

- **Trip Records**: 12 monthly parquet files from 2023 (January-December)
- **Taxi Zones**: Shapefile data for geographic analysis
- **Cleaned Dataset**: Pre-processed sample data for quick analysis

## License

Open source and free to use for learning purposes under the [MIT License](LICENSE).

## Note

This is an educational learning project designed to demonstrate data analysis workflows and best practices.
