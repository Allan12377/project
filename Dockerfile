FROM python:3.11-slim

WORKDIR /app

COPY app.py .

EXPOSE 8070

CMD [ "python", "app.py" ]

