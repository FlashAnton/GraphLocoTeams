#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Тест для проверки ID пользователей
"""

import requests
import json

def check_user_ids():
    """Проверка ID пользователей"""
    base_url = "http://localhost:5000"
    
    print("Проверка ID пользователей")
    print("=" * 30)
    
    session = requests.Session()
    
    # Входим как нарядчик
    login_data = {'username': 'scheduler', 'password': 'password'}
    session.post(f"{base_url}/login", data=login_data)
    
    # Создаем расписание с правильными ID
    test_schedule = {
        "name": "Тест с правильными ID",
        "date": "2024-01-15",
        "routes": [
            {
                "name": "Тестовая линия",
                "start_time": "2024-01-15T08:00:00",
                "end_time": "2024-01-15T16:00:00"
            }
        ],
        "drivers": [
            {"id": 2, "name": "Иванов И.И."},
            {"id": 3, "name": "Петров П.П."}
        ]
    }
    
    print("Создаем расписание...")
    response = session.post(f"{base_url}/create_schedule", json=test_schedule, headers={'Content-Type': 'application/json'})
    print(f"Статус: {response.status_code}")
    print(f"Ответ: {response.json()}")
    
    # Выходим и входим как driver1
    session.get(f"{base_url}/logout")
    session.post(f"{base_url}/login", data={'username': 'driver1', 'password': 'password'})
    
    # Проверяем панель машиниста
    driver_response = session.get(f"{base_url}/driver")
    print(f"Статус панели машиниста: {driver_response.status_code}")
    
    # Сохраняем HTML для анализа
    with open('driver_debug.html', 'w', encoding='utf-8') as f:
        f.write(driver_response.text)
    print("HTML сохранен в driver_debug.html")
    
    # Проверяем содержимое
    content = driver_response.text
    if "Расписание не назначено" in content:
        print("ПРОБЛЕМА: Машинист видит 'Расписание не назначено'")
    else:
        print("УСПЕХ: Машинист видит назначения")
    
    # Проверяем, есть ли назначения в HTML
    if "assignment" in content.lower() or "назначен" in content.lower():
        print("Назначения найдены в HTML")
    else:
        print("Назначения не найдены в HTML")

if __name__ == "__main__":
    check_user_ids()


