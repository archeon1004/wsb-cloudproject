from fastapi import FastAPI, Response, HTTPException, UploadFile, File
from google.cloud.speech_v2.types import cloud_speech

app = FastAPI()

speech_config = cloud_speech.RecognitionConfig(
    auto_decoding_config=cloud_speech.AutoDetectDecodingConfig(),
    language_codes=["auto"],
    model="chirp_3",
)


@app.get("/HealthStatus", status_code=200)
def heatlh_status():
    return Response(status_code=200,content="Healthy")


@app.post("/api/UploadRecord")
async def upload_record(file: UploadFile = File(...)):
    ALLOWED_TYPES = {"audio/wav", "audio/x-wav", "audio/mpeg", "audio/webm"}
    declared_type = file.content_type
    if declared_type not in ALLOWED_TYPES:
        raise HTTPException(status_code=415, detail="Not Allowed file extension")
    return Response(status_code=204)
