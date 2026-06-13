# 🦁 Zoo Data Project

Проект генерирует CSV-данные о животных зоопарка и создаёт HTML-отчёт с их анализом.
Каждая сущность работает в отдельном Docker-контейнере, данные хранятся локально на хосте.

---

## Структура проекта

```
zoo-project/
├── data/               # Сюда сохраняются data.csv и report.html
├── local_data/         # Для локальной отладки генератора
├── generator/
│   ├── Dockerfile
│   └── generate.py     # Генератор CSV с данными о животных
├── reporter/
│   ├── Dockerfile
│   ├── report.js       # Аналитик: читает CSV, пишет HTML-отчёт
│   └── package.json
├── run.sh              # Главный управляющий скрипт
├── .gitignore
└── README.md
```

---

## Быстрый старт

```bash
chmod +x run.sh

./run.sh build_generator   # Собрать образ генератора
./run.sh run_generator     # Создать data/data.csv

./run.sh build_reporter    # Собрать образ аналитика
./run.sh run_reporter      # Создать data/report.html
```

Открой `data/report.html` в браузере или через онлайн-инструмент для просмотра HTML.

---

## Все команды run.sh

| Команда | Описание |
|---|---|
| `./run.sh build_generator` | Собрать Docker-образ генератора |
| `./run.sh run_generator` | Запустить контейнер → создаст `data/data.csv` |
| `./run.sh create_local_data` | Создать `local_data/data.csv` локально (без Docker) |
| `./run.sh build_reporter` | Собрать Docker-образ аналитика |
| `./run.sh run_reporter` | Запустить контейнер → создаст `data/report.html` |
| `./run.sh structure` | Вывести структуру файлов и директорий |
| `./run.sh clear_data` | Удалить все `.csv` и `.html` из `data/` |
| `./run.sh inside_generator` | Показать содержимое `/data` изнутри контейнера генератора |
| `./run.sh inside_reporter` | Показать содержимое `/data` изнутри контейнера аналитика |
| `./run.sh report_server` | Запустить nginx-сервер на порту 8080 |

---

## Как открыть отчёт в браузере через GitHub Codespaces

### Цепочка проброса портов

```
Твой браузер → порт Codespaces (HTTPS) → хост Codespaces (порт 8080) → контейнер nginx (порт 80) → report.html
```

### Шаги

1. Убедись, что отчёт сгенерирован:
   ```bash
   ./run.sh build_generator && ./run.sh run_generator
   ./run.sh build_reporter  && ./run.sh run_reporter
   ```

2. Запусти веб-сервер:
   ```bash
   ./run.sh report_server
   ```
   Это запустит контейнер **nginx:alpine**, который монтирует папку `data/`
   как корень веб-сервера и слушает порт `8080` на хосте Codespaces.

3. В интерфейсе GitHub Codespaces перейди во вкладку **Ports** (рядом с Terminal).

4. Найди порт **8080** в списке — Codespaces автоматически его обнаружит.
   Нажми на иконку **Open in Browser** (глобус) рядом с ним.

5. В открывшейся вкладке добавь к URL путь `/report.html`:
   ```
   https://<твой-codespace>.github.dev/report.html
   ```

### Почему именно так

- Контейнер nginx работает **внутри Codespaces**, а не на твоём компьютере.
- Флаг `-p 8080:80` пробрасывает порт 80 контейнера на порт 8080 хоста Codespaces.
- GitHub Codespaces автоматически туннелирует порты хоста наружу через HTTPS,
  поэтому браузер на твоём компьютере может достучаться до сервера внутри контейнера.

---

## Данные

Генерируется 50 строк со следующими колонками:

| Колонка | Тип | Описание |
|---|---|---|
| `animal_name` | категориальный | Кличка животного |
| `species` | категориальный | Вид (Lion, Tiger, ...) |
| `age` | числовой | Возраст в годах |
| `weight_kg` | числовой | Вес в кг |
| `enclosure_zone` | категориальный | Зона вольера (Africa, Asia, ...) |
| `is_predator` | категориальный | Хищник (yes/no) |
