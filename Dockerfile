FROM python:3.12-slim

RUN apt-get update && apt-get install -y \
    ffmpeg curl git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

RUN pip install uv && \
    uv pip install --system -e . greenlet

CMD ["python", "-m", "selfbot.app"]
