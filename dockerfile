FROM python:3.12.7

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    libgl1 \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir \
    tensorflow-cpu==2.15.1 \
    opencv-python==4.10.0.84 \
    numpy==1.26.4

COPY a.py keras_model.h5 labels.txt /app/

CMD ["python", "a.py"]
