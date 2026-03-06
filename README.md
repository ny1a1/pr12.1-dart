# Практична робота №12.2
# Варіант 2: Система оцінювання

## Структура проєкту
- `lib/models/student.dart` — модель студента.
- `lib/services/grade_calculator.dart` — сервіс для обчислення середнього балу, GPA та літерної оцінки.
- `lib/managers/course_manager.dart` — менеджер курсів, який працює з репозиторієм студентів.

## Тести
Тести знаходяться у папці `test/`:
- `test/unit/models/student_test.dart` — перевірка моделі Student.
- `test/unit/services/grade_calculator_test.dart` — перевірка GradeCalculator.
- `test/unit/managers/course_manager_test.dart` — перевірка CourseManager.

### Основні кейси:
- Додавання оцінки студенту.
- Формування звіту по студенту.
- Вибір топ‑N студентів за середнім балом.
- Граничні випадки (порожній список, n > кількість студентів).
- Перевірка `fromJson/toJson`, `copyWith`, `averageGrade`, `==`, `hashCode`.
- Перевірка GPA та літерних оцінок.

## Запуск тестів
```bash
flutter test --coverage
```