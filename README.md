# AirLedger

AirLedger is a comprehensive, machine-learning-powered Air Quality Index (AQI) prediction and risk analysis platform. Designed to offer real-time insights, multi-day forecasting, and actionable policy recommendations, it bridges the gap between raw environmental data and public health mitigation strategies.

The project features a **Python (Flask) Backend** handling machine learning operations, data aggregation, and model serving, coupled with a highly interactive **React (Vite) Frontend** built with Tailwind CSS and Recharts for premium data visualization.

---

## 🌟 Comprehensive Feature Set

### 1. Advanced AQI Prediction Engine
- Takes in a robust set of 13 features: Pollutants (`PM2.5`, `PM10`, `NO2`, `SO2`, `CO`), Weather conditions (`Temperature`, `Humidity`, `Wind Speed`, `Rainfall`, `Visibility`), and Temporal data (`Month`, `Day of the Week`, `Is Weekend`).
- Returns a precise, continuous AQI value using trained regression models.
- Predicts AQI category (Good, Satisfactory, Moderate, Poor, Very Poor, Severe) with intuitive color coding.

### 2. Multi-Class Risk Classification
- Along with the raw AQI value, a separate classification model runs in parallel to categorize the situation into three actionable Risk Levels: **Safe**, **Moderate**, and **High Risk**.
- Calculates and displays the exact probability percentages for each risk class, offering transparency into the model's confidence.

### 3. Contextual Actionable Recommendations
- Dynamically generates priority-based (High, Medium, Low, Info) pollution control advisories depending on the severity of the predicted AQI.
- **High Risk (>300):** Suggests aggressive measures like Odd-Even vehicle schemes, halting construction, Work-From-Home advisories, and banning stubble burning.
- **Moderate Risk (>200):** Suggests traffic signal optimization, water sprinklers, and increased public transport.
- **Lower Risk:** Suggests promoting cycling, greening drives, and continued monitoring.

### 4. Pollution Budgeting
- Compares the predicted AQI against a "safe limit" threshold (AQI = 100).
- Calculates the "overshoot" or exact amount by which the environment exceeds the safe carrying capacity, making the concept of pollution easier to understand as a depleted budget.

### 5. 7-Day Forecasting
- Simulates a 7-day AQI forecast utilizing base environmental parameters, seasonal variations, and realistic atmospheric noise modeling.
- Returns daily projected AQI, risk levels, and color-coded categories for the upcoming week.

### 6. Interactive Analytics Dashboard
- **Trend Analysis:** 60-day historical moving average line charts.
- **Monthly Insights:** Bar charts showcasing the month-by-month average AQI throughout the year.
- **Spatial / Location Analysis:** Compares historical AQI averages across different geographic locations/stations.
- **Risk Distribution:** Donut charts illustrating the proportion of Safe, Moderate, and High-Risk days in the historical dataset.
- **Key Stats:** Overall statistics including Average AQI, Maximum/Minimum AQI, Total High Risk days, and Safe days.

### 7. Model Insights & Transparency (XAI)
- Dedicated page for Model evaluation and Explainable AI (XAI).
- Exposes internal evaluation metrics for regression (R², RMSE, MAE) and classification (Accuracy, precision, recall).
- Visualizes the **Confusion Matrix** to show True Positives vs. False Positives.
- Displays **Feature Importance** rankings, explaining exactly which variables (e.g., PM2.5, Temperature) have the highest weight in determining the final AQI.

### 8. Automated Setup & Zero-Config Run Script
- Included `run.bat` batch script detects whether Python and Node.js are installed.
- Automatically handles the creation of virtual environments, dependency installation, dynamic model training (if models are missing), and simultaneous spin-up of both Backend and Frontend servers with colored terminal output.

---

## 🛠️ Technology Stack

### Backend (Machine Learning & API)
- **Python 3.x**
- **Flask:** REST API framework serving predictions and stats.
- **Pandas & NumPy:** Data wrangling, preprocessing, and numerical transformations.
- **Scikit-Learn:** Machine learning library used for building models, scaling features, and calculating metrics.
- **Joblib:** Fast serialization of trained models and scalers.

### Frontend (UI & Data Visualization)
- **React 18:** Component-based UI library.
- **Vite:** Next-generation frontend tooling and bundler for fast HMR.
- **Tailwind CSS:** Utility-first CSS framework for custom, premium, responsive styling.
- **Recharts:** Composable charting library built on React components.
- **React Router DOM:** Client-side routing for navigating between Dashboard, Predict, Forecast, and Model views.
- **Lucide React:** Beautiful and consistent iconography.

---

## 🧠 Machine Learning Architecture

The system trains multiple algorithms automatically to find the best fit, evaluating them on the `delhi_aqi_data.csv` dataset.

1. **Regression Models (For continuous AQI prediction):**
   - Evaluates: *Linear Regression, Random Forest Regressor, Gradient Boosting Regressor.*
   - Selects the best performing model based on R² Score.

2. **Classification Models (For Risk Level classification):**
   - Evaluates: *Logistic Regression, Random Forest Classifier.*
   - Selects the model with the highest Accuracy score.

3. **Preprocessing:**
   - Automatically handles missing values.
   - Applies `StandardScaler` to normalize the 13-dimensional input vectors before passing them to models.

---

## 📂 Project Structure

```text
AirLedger/
│
├── run.bat                 # 1-Click Startup & Setup script for Windows
├── README.md               # Project Documentation
│
├── backend/                # Python / Flask / ML Directory
│   ├── app.py              # Main Flask REST API application
│   ├── train.py            # ML Training pipeline script
│   ├── requirements.txt    # Python dependencies
│   ├── data/
│   │   └── delhi_aqi_data.csv # Raw historical dataset
│   └── model/              # Auto-generated folder containing trained artifacts
│       ├── aqi_regressor.joblib
│       ├── risk_classifier.joblib
│       ├── scaler.joblib
│       └── meta.json       # Metrics and feature importances
│
└── frontend/               # React / Vite Directory
    ├── package.json        # Node dependencies and scripts
    ├── tailwind.config.js  # UI Theme configuration
    ├── vite.config.js      # Vite configuration
    └── src/
        ├── App.jsx         # Main router and layout
        ├── main.jsx        # React entry point
        ├── index.css       # Global CSS and Tailwind directives
        ├── components/     # Reusable UI components (Sidebar, etc.)
        └── pages/          # Application views
            ├── Dashboard.jsx
            ├── Predict.jsx
            ├── Forecast.jsx
            └── ModelInsights.jsx
```

---

## 🚀 Installation & Setup

### Method 1: The One-Click Way (Windows)
The easiest way to start the project. Ensure you have **Python** and **Node.js** added to your system PATH.
1. Open the project root folder.
2. Double-click the `run.bat` file.
3. The script will automatically:
   - Create a Python Virtual Environment (`venv`).
   - Install all Python dependencies from `requirements.txt`.
   - Train the Machine Learning models using `train.py` (if not already trained).
   - Install all Node.js dependencies using `npm install`.
   - Start the Flask backend on `http://localhost:5000`.
   - Start the Vite frontend on `http://localhost:5173` and open it in your default browser.

### Method 2: Manual Setup

#### 1. Backend Setup
```bash
cd backend
python -m venv venv
# Activate virtual environment:
# Windows: venv\Scripts\activate
# Mac/Linux: source venv/bin/activate

pip install -r requirements.txt

# Run the training script to generate models
python train.py

# Start the Flask API
python app.py
```

#### 2. Frontend Setup
Open a new terminal window:
```bash
cd frontend
npm install
npm run dev
```
Visit `http://localhost:5173` in your browser.

---

## 🌐 API Endpoints

The Flask backend exposes the following RESTful endpoints:

- **`GET /api/health`**
  - Health check endpoint. Returns API status.
- **`GET /api/dashboard`**
  - Returns historical aggregates, time-series trends, location averages, and risk distributions.
- **`POST /api/predict`**
  - **Payload:** JSON object containing 13 features (PM2.5, Temperature, etc.)
  - **Returns:** Predicted AQI, AQI Category (Color coded), Risk Level (Safe/Moderate/High), Risk Probabilities, Contextual Recommendations, and Pollution Budget.
- **`GET /api/model-info`**
  - Returns evaluation metrics (R², RMSE, Accuracy), feature importance mappings, and confusion matrix data for the frontend to render.
- **`POST /api/forecast`**
  - **Payload:** JSON object containing base environmental parameters.
  - **Returns:** A simulated 7-day forecast array with AQI predictions and risk categories for each upcoming day.

---

## 🎨 UI/UX Highlights
- **Dark "Carbon" Theme:** A modern, sleek dark mode tailored for data-heavy interfaces.
- **Responsive Layout:** A flexible flexbox/grid layout that adapts beautifully to different screen sizes.
- **Interactive Charts:** Hoverable, responsive Recharts components that make time-series analysis intuitive.
- **Micro-Animations:** Smooth transitions, state changes, and hover effects for a premium feel.

---

## 🔮 Future Enhancements (Roadmap)
- Integration with live IoT sensors to pull real-time PM2.5 and gas levels directly into the dashboard.
- Support for multiple cities with geographic filtering.
- SMS/Email alert integrations for when severe AQI thresholds are breached.
