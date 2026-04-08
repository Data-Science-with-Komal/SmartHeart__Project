# SmartHeart__Project
"An end-to-end Machine Learning pipeline utilizing MySQL for data storage and Random Forest for diabetes risk prediction. Features automated data cleaning, feature engineering, and a real-time clinical risk assessment tool."
# 🏥 SmartHealth: End-to-End Diabetes Prediction Pipeline

This project demonstrates a complete Data Science lifecycle—integrating a relational database (MySQL) with a machine learning model (Random Forest) to predict the likelihood of diabetes based on clinical biometrics.

## 🚀 Project Highlights
- **Full-Stack Data Integration:** Direct connection between Python and MySQL for real-time data retrieval.
- **Clinical Data Cleaning:** Intelligent handling of missing data (imputing medians for biologically impossible 0-values in Glucose/BMI).
- **Predictive Modeling:** A Random Forest Classifier optimized with balanced class weights to handle healthcare data imbalances.
- **Risk Assessment Tool:** A custom function that allows clinicians to input new patient data and receive a risk probability percentage.

## 🛠️ Tech Stack
- **Database:** MySQL
- **Languages:** Python (SQLAlchemy / MySQL-Connector)
- **Libraries:** Pandas, NumPy, Scikit-Learn
- **Visualization:** Seaborn, Matplotlib

## 📊 Key Results
- **Model Accuracy:** ~80%
- **Top Predictors:** Glucose Level, BMI, and Age.
- **Visualizations:** Correlation heatmaps, Confusion Matrices, and Feature Importance charts.

## 📂 Project Structure
- `data_cleaning.py`: Script for handling the PIMA dataset zeros and outliers.
- `db_connection.py`: MySQL database setup and connection logic.
- `model_training.ipynb`: The core Jupyter Notebook containing the ML pipeline and visualizations.

## 🔧 How to Use
1. Import the `.sql` file into your MySQL Workbench.
2. Update the `password` variable in the connection cell.
3. Run the notebook to train the model and generate the risk assessment report.
