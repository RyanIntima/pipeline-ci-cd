FROM python:3.12-slim

COPY requirements.txt /app_teste/

WORKDIR /app_teste/

RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/* \
    pip install -r requirements.txt
    
COPY . .

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]