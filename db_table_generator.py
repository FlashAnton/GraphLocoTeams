"""
Генератор таблицы расписания из базы данных PostgreSQL
Заменитель table_generator.py
"""
def get_models():
    """Получает модели и объект db из текущего приложения"""
    from app import db, Station, Direction, HourInterval, DirectionHourCount
    return db, Station, Direction, HourInterval, DirectionHourCount


def get_schedule_table_data():
    """
    Читает данные из базы данных и возвращает их 
    в формате, удобном для отображения в виде таблицы.
    """
    try:
        db, Station, Direction, HourInterval, DirectionHourCount = get_models()
        
        # Получаем станции (направления)
        directions = db.session.scalars(db.select(Direction).order_by(Direction.start_idx, Direction.end_idx)).all()
        
        if not directions:
            return {'error': 'В базе данных нет направлений движения.'}
        
        # Получаем часовые интервалы
        hour_intervals = db.session.scalars(db.select(HourInterval).order_by(HourInterval.order_index)).all()
        
        if not hour_intervals:
            return {'error': 'В базе данных нет часовых интервалов.'}
        
        # Формируем заголовки (часовые интервалы)
        headers = [hi.label for hi in hour_intervals]
        
        # Формируем строки таблицы
        rows = []
        for direction in directions:
            row_data = {'station': direction.name}
            
            # Получаем количество поездов для каждого часа
            hour_counts = db.session.scalars(db.select(DirectionHourCount).filter_by(direction_id=direction.id).join(HourInterval).order_by(HourInterval.order_index)).all()
            
            # Создаем словарь для быстрого поиска
            counts_dict = {hc.hour_interval_id: hc.train_count for hc in hour_counts}
            
            # Заполняем данные по каждому часовому интервалу
            for hour_interval in hour_intervals:
                count = counts_dict.get(hour_interval.id, 0)
                row_data[hour_interval.label] = count
            
            rows.append(row_data)
        
        return {
            'headers': headers,
            'rows': rows
        }
        
    except Exception as e:
        return {'error': f'Ошибка при загрузке данных из базы данных: {str(e)}'}

