from fastapi import FastAPI

app = FastAPI(title="Edu-OS API")

@app.get("/")
def read_root():
	return {
		"message": "edu-OS Backend is Live"
	}

@app.get("/health")
def health():
	return {
		"status": "healthy"
	}
