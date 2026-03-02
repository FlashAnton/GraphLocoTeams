# -- Active: 1764617665685@@192.168.21.122@5432
import os

class Config:
    SECRET_KEY = os.environ.get('SECRET_KEY') or 'your-secret-key-here'
    # Use SQLite database
    DB_USER = os.environ.get('DB_USER') or ''       # Твой пользователь (например, 'blant')
    DB_PASS = os.environ.get('DB_PASS') or ''       # Твой пароль
    DB_HOST = os.environ.get('DB_HOST') or '' # IP твоего LXC контейнера
    DB_PORT = os.environ.get('DB_PORT') or ''           # Стандартный порт
    DB_NAME = os.environ.get('DB_NAME') or '' # Имя базы данных
    
    # Собираем строку подключения
    db_url = os.environ.get('DATABASE_URL')
    if db_url:
        if db_url.startswith('postgresql') and 'client_encoding' not in db_url:
            db_url += '?client_encoding=utf8'
        SQLALCHEMY_DATABASE_URI = db_url
    else:
        # Собираем строку подключения из отдельных переменных и добавляем кодировку
        SQLALCHEMY_DATABASE_URI = (
            f"postgresql://{DB_USER}:{DB_PASS}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
            "?client_encoding=utf8"
        )
    
    SQLALCHEMY_TRACK_MODIFICATIONS = False
    SQLALCHEMY_ENGINE_OPTIONS = {
        'pool_pre_ping': True,
    }
