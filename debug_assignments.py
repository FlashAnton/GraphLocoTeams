#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Тестовый скрипт для отладки создания назначений
"""

import requests
import json
from datetime import datetime

def debug_assignments():
    """Отладка создания назначений"""
    base_url = "http://localhost:5000"
    
    print("Отладка создания назначений")
    print("=" * 50)
    
    # Создаем сессию для сохранения cookies
    session = requests.Session()
    
    # Входим как нарядчик
    login_data = {
        'username': 'scheduler',
        'password': 'password'
    }
    
    try:
        # Логин нарядчика
        login_response = session.post(f"{base_url}/login", data=login_data)
        if login_response.status_code == 302:
            print("Успешный вход как нарядчик")
        else:
            print(f"Ошибка входа нарядчика: {login_response.status_code}")
            return False
        
        # Создаем простое тестовое расписание
        test_schedule = {
            "name": "Отладочное расписание",
            "date": "2024-01-15",
            "routes": [
                {
                    "name": "Тестовая линия",
                    "start_time": "2024-01-15T08:00:00",
                    "end_time": "2024-01-15T16:00:00"
                }
            ],
            "drivers": [
                {"id": 2, "name": "Иванов И.И."}
            ]
        }
        
        print("Отправляем данные расписания:")
        print(f"Маршруты: {len(test_schedule['routes'])}")
        print(f"Машинисты: {len(test_schedule['drivers'])}")
        
        # Отправляем запрос на создание расписания
        create_response = session.post(
            f"{base_url}/create_schedule",
            json=test_schedule,
            headers={'Content-Type': 'application/json'}
        )
        
        print(f"Статус ответа: {create_response.status_code}")
        
        if create_response.status_code == 200:
            result = create_response.json()
            print(f"Ответ сервера: {result}")
            
            if result.get('success'):
                schedule_id = result.get('schedule_id')
                print(f"Расписание создано с ID: {schedule_id}")
                
                # Выходим из системы нарядчика
                session.get(f"{base_url}/logout")
                
                # Входим как машинист
                driver_login_data = {
                    'username': 'driver1',
                    'password': 'password'
                }
                
                driver_login_response = session.post(f"{base_url}/login", data=driver_login_data)
                if driver_login_response.status_code == 302:
                    print("Успешный вход как машинист")
                    
                    # Проверяем панель машиниста
                    driver_dashboard_response = session.get(f"{base_url}/driver")
                    if driver_dashboard_response.status_code == 200:
                        print("Панель машиниста доступна")
                        
                        # Проверяем содержимое страницы
                        page_content = driver_dashboard_response.text
                        
                        if "Расписание не назначено" in page_content:
                            print("❌ ПРОБЛЕМА: Машинист видит 'Расписание не назначено'")
                        else:
                            print("✅ Машинист видит назначения")
                        
                        if "Иванов И.И." in page_content:
                            print("✅ Имя машиниста найдено")
                        else:
                            print("❌ Имя машиниста не найдено")
                        
                        if "Тестовая линия" in page_content:
                            print("✅ Название маршрута найдено")
                        else:
                            print("❌ Название маршрута не найдено")
                        
                        # Сохраняем HTML для анализа
                        with open('driver_page_debug.html', 'w', encoding='utf-8') as f:
                            f.write(page_content)
                        print("HTML страницы сохранен в driver_page_debug.html")
                        
                    else:
                        print(f"Ошибка доступа к панели машиниста: {driver_dashboard_response.status_code}")
                else:
                    print(f"Ошибка входа машиниста: {driver_login_response.status_code}")
            else:
                print(f"Ошибка создания расписания: {result.get('error')}")
        else:
            print(f"Ошибка запроса создания расписания: {create_response.status_code}")
            print(f"Ответ сервера: {create_response.text}")
            
    except Exception as e:
        print(f"Ошибка при тестировании: {e}")
        import traceback
        traceback.print_exc()

if __name__ == "__main__":
    debug_assignments()


