FROM python:3.12-slim
WORKDIR /app
COPY 1.py .
CMD ["python", "1.py"]
