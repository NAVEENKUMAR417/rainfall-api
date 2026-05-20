from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
import numpy as np
import joblib

app = FastAPI()

#  CORS ENABLED
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

model = joblib.load("rainfall_model.pkl")


@app.get("/")
def home():
    return {"message": "Rainfall Prediction API is running"}


@app.post("/predict")
def predict(data: dict):

    input_data = np.array([[
        data["pressure"],
        data["max_temp"],
        data["temperature"],
        data["min_temp"],
        data["dew_point"],
        data["humidity"],
        data["cloud_coverage"],
        data["sunshine"],
        data["wind_direction"],
        data["wind_speed"]
    ]])

    prediction = model.predict(input_data)[0]

    return {
        "prediction": "Rainfall" if prediction == 1 else "No Rainfall"
    }