FROM python:3.15-slim AS css

# libsass has no musl wheels: the CSS is compiled here, as in debug mode
WORKDIR /build
COPY requirements.txt requirements-dev.txt ./
RUN pip install --no-cache-dir -r requirements-dev.txt
COPY static/style.scss ./
RUN pysassc --style compressed style.scss style.css


FROM python:3.15-alpine

WORKDIR /app

COPY . .
COPY --from=css /build/style.css ./static/

RUN pip install --no-cache-dir -r requirements.txt

ENV FLASK_ENV=production
ENV PYTHONUNBUFFERED=1

CMD ["gunicorn", "app:app", "-b", "0.0.0.0:80", "--workers", "4"]
