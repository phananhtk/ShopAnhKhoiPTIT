FROM python:3.12-slim
WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1
RUN pip install --no-cache-dir reportlab==4.4.4 gunicorn==23.0.0
COPY fonts/ fonts/
COPY invoice.py .
USER 65534:65534
CMD ["gunicorn","--bind","0.0.0.0:8000","--workers","2","--timeout","20","invoice:app"]
