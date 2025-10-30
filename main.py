from flask import Flask, render_template

# Инициализируем приложение Flask
app = Flask(__name__)

# Определяем маршрут для главной страницы
@app.route('/')
def home():
    # Отображаем шаблон index.html
    return render_template('index.html')

# Запускаем приложение, если файл запущен напрямую
if __name__ == '__main__':
    # debug=True полезно для разработки, но не рекомендуется для продакшена
    app.run(debug=True, host='0.0.0.0')