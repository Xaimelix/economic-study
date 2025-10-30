# Использовать официальный образ Python как базу
FROM python:3.11-slim

# Установить рабочую директорию в контейнере
WORKDIR /app

# Скопировать requirements.txt и установить зависимости
# Используем COPY --chown для лучшей безопасности
COPY --chown=root:root requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Скопировать остальную часть приложения (app.py и templates/)
COPY --chown=root:root . .

# Открыть порт 5000 для внешнего мира
EXPOSE 5000

# Команда для запуска приложения при старте контейнера
# Используем gunicorn для более надежного продакшн-сервера
# Но для простоты оставим чистый Flask. В app.py мы указали host='0.0.0.0'
CMD ["python", "app.py"]