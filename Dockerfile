FROM python:3.14-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt \
    && pip install --no-cache-dir "psycopg[binary]" \
    && rm -rf /root/.cache/pip

COPY . .

EXPOSE 8000

CMD ["python", "run.py"]