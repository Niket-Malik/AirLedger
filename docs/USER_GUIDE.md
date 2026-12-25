# AirLedger user guide

## 1. Getting started

- For prerequisites and installation, follow the README's [first-time setup](../README.md#first-time-setup).
- For an existing installation, double-click `run.bat` in the project root. Wait for the two server windows to start, then open [http://localhost:5173](http://localhost:5173).
- The sidebar provides four pages. Keep the Flask backend and Vite frontend running while using the application.

| Page | What to explore |
| --- | --- |
| Dashboard | Historical AQI statistics and charts |
| Predict AQI | Environmental inputs, estimated AQI, risk and recommendations |
| 7-Day Forecast | Simulated daily AQI and risk from baseline conditions |
| Model Insights | Saved model evaluation and confusion matrix |

## 2. Explore the historical dashboard

The Dashboard displays the average and peak AQI, Safe Days, High-Risk Days, and risk distribution from the 1,095 observations in the bundled CSV. The recent trend uses the final 60 dated rows grouped by date. Monthly averages combine observations from the same calendar month across years. The location comparison shows average AQI for each of the seven locations.

Hover over the interactive charts to see values for individual dates, months, or risk classes. See the [dashboard screenshot](screenshots/dashboard.png) for a complete overview. All displayed observations come from the local dataset, which ends in December 2024.

## 3. Predict AQI

1. Select **Predict AQI** in the sidebar.
2. Enter your environmental parameters, or choose **Winter**, **Summer**, or **Monsoon** to populate an example scenario.
3. Check the input units. Pollutants PM2.5, PM10, NO2 and SO2 use μg/m³, and CO uses mg/m³. Weather fields use °C, %, km/h, mm and km. Month is 1–12, and day of week runs from 0 (Monday) to 6 (Sunday). The app derives the weekend indicator from the day field.
4. Click **Predict AQI** and wait for the result cards.

![Prediction input form populated using the Winter preset](screenshots/aqi-prediction-input.png)

### Interpret the result

- **Predicted AQI** is the regression model's estimate on a 0–500 scale, rounded to a whole number on the gauge. Larger AQI values indicate higher pollution. The six bands are Good, Satisfactory, Moderate, Poor, Very Poor and Severe, defined across 0–50, 51–100, 101–200, 201–300, 301–400 and 401–500 respectively. The existing category lookup can assign the Severe fallback to fractional values in the gaps between those bands. Refer to the numeric AQI when interpreting borderline results.
- **Risk probabilities** are the classification model's estimated probabilities for Safe, Moderate and High Risk. The risk label is a separate prediction from the AQI category.
- **Pollution budget** compares the predicted AQI with the reference limit of 100. Overshoot is `max(0, predicted AQI - 100)` in AQI units.
- **Recommendations** show rule-based actions at Info, Low, Medium or High priority, depending on the predicted AQI thresholds of 100, 200 and 300. Scroll down to read the complete list if needed.

The screenshot in the README shows the Winter preset producing AQI 344.6 (Very Poor), High Risk, and an overshoot of 244.6. [View the prediction result](screenshots/aqi-prediction-result.png).

## 4. Generate a seven-day forecast

1. Choose **7-Day Forecast**.
2. Enter baseline PM2.5, temperature, humidity, and wind speed. For an illustrative winter scenario, use PM2.5 `120`, temperature `15`, humidity `65` and wind speed `4`.
3. Click **Generate Forecast**. The projection chart shows estimated daily AQI, and the seven cards show dates, rounded AQI, categories and risk labels.
4. Generate again to explore another simulation. The backend adds random variations to baseline inputs and derives pollutant and calendar features. Although the form includes a Month input, the backend uses the actual upcoming calendar dates for the month feature.

[View the simulated forecast](screenshots/seven-day-forecast.png). The values vary between runs because the simulation includes randomness.

## 5. Read model insights

Select **Model Insights** to compare the evaluation results saved during training. The page shows the best regressor by R² and the best classifier by accuracy, along with the 13 input features.

| Metric | Interpretation |
| --- | --- |
| MAE | Mean absolute AQI prediction error. Lower is better. |
| RMSE | Root mean squared AQI prediction error, giving more weight to larger errors. Lower is better. |
| R² | Proportion of target variance explained by the regression model. Higher is better. |
| Accuracy | Fraction of correctly classified risk labels. Higher is better. |
| Confusion matrix | Actual risk classes in rows and predicted risk classes in columns. Diagonal counts are correct classifications. |

The saved Linear Regression model has R² 0.9914, MAE 7.93, and RMSE 10.35. The saved Random Forest Classifier has 94.52% accuracy. Feature importance appears when the selected regressor supplies feature-importance values. The bundled Linear Regression artifact has no saved feature-importance values, so this chart is absent.

[View the model insights and confusion matrix](screenshots/model-insights.png). See the README's [machine-learning workflow](../README.md#machine-learning-workflow) and [limitations](../README.md#limitations) for evaluation context.

## 6. Common startup problems

| Symptom | What to check |
| --- | --- |
| Python or npm is unrecognized | Install Python and Node.js, add them to PATH, and open a new terminal. Check the prerequisite commands in the [README](../README.md#prerequisites). |
| Model fails to load with `InconsistentVersionWarning` or tree constructor error | Stop the servers and follow [model compatibility troubleshooting](../README.md#model-compatibility-troubleshooting) to install scikit-learn 1.9.0 in `backend/venv`. Then run `run.bat` again. |
| Backend fails to start | Read the Backend window error. Verify the virtual environment, installed dependencies, and that all four files exist under `backend/model/`. Follow [manual startup](../README.md#manual-startup-windows-powershell) if necessary. |
| Browser opens before the frontend is ready | Wait for the Vite window to show its Local URL, then refresh `http://localhost:5173`. |
| Dashboard says API error or predictions fail | Visit [backend health](http://localhost:5000/api/health). If it fails, start the backend and review its terminal output. |
| Port 5000 or 5173 is occupied | Stop an earlier AirLedger instance or free the port, then restart. Vite may select another port automatically, in which case use the Local URL printed in its terminal. |
| Dependency installation fails | Confirm network access, review the terminal error, and follow the [manual startup](../README.md#manual-startup-windows-powershell) commands to see installation output. |

## 7. Stop and restart

Press Ctrl+C in both server windows, confirm termination if prompted, and close the windows. Closing the browser leaves the servers running. When you return, run `run.bat` again from the same project directory. Existing dependencies and model artifacts are reused as described in [How to run again](../README.md#how-to-run-again).
