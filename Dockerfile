FROM python:3.12-slim
WORKDIR /srv
COPY ["fizo-userbot (1).zip", "fizo-userbot.zip"]
RUN python -m zipfile -e fizo-userbot.zip .
WORKDIR /srv/fizo
RUN pip install --no-cache-dir -r requirements.txt
CMD ["python", "-m", "app.main"]
