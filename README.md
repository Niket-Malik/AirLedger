# AirLedger

AirLedger is a full-stack air quality analysis application developed as a Semester 4 B.Tech academic project at JIIT. It applies machine learning to environmental parameters to estimate the Air Quality Index (AQI), classify pollution risk, and explore historical Delhi-NCR air quality patterns through an interactive web dashboard.

## Features

- **AQI prediction** from 13 pollutant, weather, and temporal features, with seasonal presets and colour-coded AQI categories.
- **Risk classification** into Safe, Moderate, and High Risk, with predicted class probabilities.
- **Pollution budget** showing whether AQI exceeds the application's reference limit of 100 and by how much, with rule-based pollution control recommendations.
- **Seven-day simulated forecast** based on user-supplied atmospheric conditions and varying daily inputs to the trained models.
- **Historical dashboard** with summary statistics, recent AQI trends, monthly averages, location comparisons, and risk distribution.
- **Model insights** with model comparisons, evaluation metrics, a confusion matrix, and feature importance when available from the selected regressor.

## Technology stack

| Component | Technology |
| --- | --- |
| Frontend | React 18, Vite, Tailwind CSS, React Router, Lucide React |
| API | Python, Flask |
| Data processing and ML | Pandas, NumPy, Scikit-learn, Joblib |
| Data visualization | Recharts, SVG AQI gauge |
| Data and artifacts | CSV, Joblib, JSON |

## Architecture

The React frontend sends environmental inputs to the Flask REST API and renders its JSON responses. The backend loads the saved scaler and models for inference, reads the bundled dataset to aggregate historical analytics, and serves training metrics from `model/meta.json`.

| API endpoint | Purpose |
| --- | --- |
| `GET /api/health` | Backend status |
| `GET /api/dashboard` | Historical aggregates and charts |
| `POST /api/predict` | AQI, risk, probabilities, budget and recommendations |
| `POST /api/forecast` | Seven simulated daily projections |
| `GET /api/model-info` | Model evaluation results and feature metadata |

## Machine-learning workflow

1. **Dataset.** `backend/data/delhi_aqi_data.csv` contains 1,095 dated observations from seven Delhi-NCR locations, covering January 2022 to December 2024. Its original collection source is unspecified in the repository.
2. **Features.** PM2.5, PM10, NO2, SO2, CO, temperature, humidity, wind speed, rainfall, visibility, month, day of week, and weekend indicator. The targets are `aqi` and `risk_level`.
3. **Preprocessing.** `train.py` drops rows with missing values, scales the input columns using `StandardScaler`, and creates an 80/20 train/test split with a fixed random seed.
4. **Model training and selection.** Linear Regression, Random Forest Regressor, and Gradient Boosting Regressor are evaluated using R². Logistic Regression and Random Forest Classifier are evaluated using accuracy. The best models and fitted scaler are serialized with Joblib.
5. **Inference.** The API scales new inputs, predicts continuous AQI (limited to 0–500), and separately predicts risk and class probabilities. The forecast uses the same models with derived pollutant values, upcoming dates, and random baseline variations.

The bundled artifacts select the following models. These are the saved evaluation results displayed in the application.

| Task | Selected model | Evaluation |
| --- | --- | --- |
| AQI regression | Linear Regression | R² 0.9914 · MAE 7.93 · RMSE 10.35 |
| Risk classification | Random Forest Classifier | Accuracy 94.52% |

## Getting started

### Prerequisites

- Windows (tested on Windows 11)
- Python 3.12 (fresh setup tested) or 3.14 ([official Windows downloads](https://www.python.org/downloads/windows/))
- Node.js 24, including npm ([official downloads](https://nodejs.org/en/download))
- [Git for Windows](https://git-scm.com/install/windows) if cloning the repository

Install Python and enable its PATH option, then install Node.js using the Windows installer with npm. Open a new PowerShell window and verify the installations.

```powershell
python --version
node --version
npm.cmd --version
```

### First-time setup

1. Clone the repository and enter the project root.

   ```powershell
   git clone https://github.com/Niket-Malik/AirLedger.git
   cd AirLedger
   ```

   Alternatively, choose **Code > Download ZIP** on the [GitHub repository](https://github.com/Niket-Malik/AirLedger), extract it, and open the folder containing `run.bat`, `backend`, and `frontend`.

2. Prepare the backend's virtual environment with the version of scikit-learn used by the bundled model artifacts. A newer version can fail to load the saved classifier.

   ```powershell
   python -m venv backend\venv
   .\backend\venv\Scripts\python.exe -m pip install -r backend\requirements.txt "scikit-learn==1.9.0"
   ```

   The commands use the Python interpreter in `backend/venv` directly, so manual activation is unnecessary. The launcher activates this same environment when it starts the backend.

3. Double-click `run.bat` in File Explorer or run it from the project root.

   ```powershell
   .\run.bat
   ```

4. The launcher creates the virtual environment if absent, checks the Python requirements, runs `train.py` if `aqi_regressor.joblib` is missing, and installs frontend packages if `frontend/node_modules` is absent. The repository already includes the trained model artifacts.
5. The launcher opens separate Backend and Frontend command windows and attempts to open the browser. Wait for both servers to finish starting, then visit the following addresses.

   - Frontend — [http://localhost:5173](http://localhost:5173)
   - Backend health check — [http://localhost:5000/api/health](http://localhost:5000/api/health)

   A successful health check returns `"status": "ok"`, and the frontend opens the Pollution Dashboard with its statistics and charts. Keep both server windows open while using AirLedger.

### How to run again

Open the existing AirLedger project folder, double-click `run.bat`, and visit [http://localhost:5173](http://localhost:5173). The launcher runs `pip install -r requirements.txt` in the virtual environment without requesting upgrades, so the compatible scikit-learn version installed during setup is reused. Frontend dependencies are installed only when `node_modules` is absent. The saved models are reused while `backend/model/aqi_regressor.joblib` exists.

To stop the app, press Ctrl+C in the Frontend and Backend server windows (confirm the batch-job prompt if shown). Close those windows and run the launcher again when needed.

### Model compatibility troubleshooting

If the backend reports an `InconsistentVersionWarning` or a tree constructor error while loading the bundled classifier, stop the servers. From the project root, install the compatible version in the existing backend environment and verify it.

```powershell
.\backend\venv\Scripts\python.exe -m pip install "scikit-learn==1.9.0"
.\backend\venv\Scripts\python.exe -c "import sklearn; print(sklearn.__version__)"
```

The version should be `1.9.0`. Launch `run.bat` again. If the virtual environment is missing, complete [first-time setup](#first-time-setup) first.

### Manual startup (Windows PowerShell)

From the project root, set up and start the backend.

```powershell
cd backend
if (-not (Test-Path .\venv\Scripts\python.exe)) { python -m venv venv }
.\venv\Scripts\python.exe -m pip install -r requirements.txt "scikit-learn==1.9.0"
.\venv\Scripts\python.exe app.py
```

If model artifacts are missing, run `.\venv\Scripts\python.exe train.py` from `backend` before starting `app.py`. The training script regenerates all model artifacts. Use the bundled models when present.

Open a second PowerShell window at the project root, then start the frontend.

```powershell
cd frontend
npm.cmd install
npm.cmd run dev
```

For subsequent manual runs with dependencies already installed, execute only the final server-start command in each directory. See the [user guide](docs/USER_GUIDE.md) for application walkthroughs and troubleshooting.

## Application screenshots

**Pollution dashboard** — historical summary, trend, risk distribution, monthly and location analytics.

![Live AirLedger dashboard with historical AQI charts](docs/screenshots/dashboard.png)

**AQI prediction** — winter preset with predicted AQI, risk probabilities, budget and recommendations.

![Live AQI prediction result showing 344.6 AQI and High Risk](docs/screenshots/aqi-prediction-result.png)

**Seven-day forecast** — simulated projections for a winter baseline.

![Live seven-day simulated forecast showing daily AQI and risk](docs/screenshots/seven-day-forecast.png)

**Model insights** — saved evaluation metrics and risk classification confusion matrix.

![Live model insights showing regression and classification metrics](docs/screenshots/model-insights.png)

The [user guide](docs/USER_GUIDE.md) also includes the prediction input interface.

## Project structure

```text
AirLedger/
├── run.bat                 # Windows setup and launcher
├── README.md
├── backend/
│   ├── app.py              # Flask API and inference
│   ├── train.py            # Model training and evaluation
│   ├── requirements.txt
│   ├── data/               # Bundled historical dataset
│   └── model/              # Saved models, scaler and metrics
├── frontend/
│   ├── package.json
│   ├── vite.config.js
│   └── src/                # React pages, components and API client
└── docs/
    ├── USER_GUIDE.md
    └── screenshots/
```

## Limitations

AirLedger is an academic ML demonstration. Dashboard analytics are derived from the bundled historical CSV. Predictions use the supplied inputs, and seven-day projections are randomized simulations using the calendar dates and baseline conditions. The app has no live sensor or weather-data feeds. The reported model metrics come from the internal split, with preprocessing fitted before splitting and model selection performed on the evaluation set. Dataset provenance and independent external validation are unspecified.
