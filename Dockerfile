FROM python:3.12-slim

# نصب پیش‌نیازهای سیستمی (برای دانلود yt-dlp و کارهای شبکه)
RUN apt-get update && apt-get install -y \
    ffmpeg curl git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# کپی کردن فایل‌های پروژه
COPY . .

# نصب پروژه و وابستگی‌ها با استفاده از uv (چون فایل uv.lock داره)
RUN pip install uv && \
    uv pip install --system -e .

# دستور اجرای ربات (طبق ساختار پروژه)
CMD ["python", "-m", "selfbot"]
