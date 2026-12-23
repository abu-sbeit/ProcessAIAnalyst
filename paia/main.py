from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()

class MessageResponse(BaseModel):
    status: str
    message: str

@app.get('/')
async def root():
    return {"message": "Welcome to PAIA"}

@app.get('/health')
async def health():
    return MessageResponse(status= "ok", message = "PAIA is up")

# def main():
#     print("Hello from paia!")


# if __name__ == "__main__":
#     main()
