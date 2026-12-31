FROM python:3.12-slim
WORKDIR /srv
COPY fizo-v4.zip .
RUN python -m zipfile -e fizo-v4.zip .
WORKDIR /srv/fizo
RUN pip install --no-cache-dir -r requirements.txt
CMD ["python", "-m", "app.main"]
