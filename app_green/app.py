from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def root():
    return {"version": "green"}

@app.get("/health")
def health():
    return {"status": "healthy", "service": "green"}