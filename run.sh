#!/bin/bash

case "$1" in

  build_generator)
    docker build -t generator ./generator
    ;;

  run_generator)
    docker run --rm \
      -v "$(pwd)/data:/data" \
      generator
    ;;

  create_local_data)
    python3 generator/generate.py local_data
    ;;

  build_reporter)
    docker build -t reporter ./reporter
    ;;

  run_reporter)
    docker run --rm \
      -v "$(pwd)/data:/data" \
      reporter
    ;;

  structure)
    find . | sort | sed 's|[^/]*/|  |g'
    ;;

  clear_data)
    rm -f data/*.csv data/*.html
    echo "Папка data/ очищена"
    ;;

  inside_generator)
    docker run --rm \
      -v "$(pwd)/data:/data" \
      --entrypoint ls \
      generator -la /data
    ;;

  inside_reporter)
    docker run --rm \
      -v "$(pwd)/data:/data" \
      --entrypoint ls \
      reporter -la /data
    ;;

  report_server)
    docker run --rm -d \
      -v "$(pwd)/data:/usr/share/nginx/html" \
      -p 8080:80 \
      --name report_server \
      nginx:alpine
    echo "Сервер запущен: http://localhost:8080/report.html"
    ;;

  *)
    echo "Доступные команды:"
    echo "  ./run.sh build_generator    - собрать образ генератора"
    echo "  ./run.sh run_generator      - запустить генератор (создаст data/data.csv)"
    echo "  ./run.sh create_local_data  - создать data.csv локально в local_data/"
    echo "  ./run.sh build_reporter     - собрать образ аналитика"
    echo "  ./run.sh run_reporter       - запустить аналитик (создаст data/report.html)"
    echo "  ./run.sh structure          - показать структуру проекта"
    echo "  ./run.sh clear_data         - удалить .csv и .html из data/"
    echo "  ./run.sh inside_generator   - показать содержимое /data внутри контейнера генератора"
    echo "  ./run.sh inside_reporter    - показать содержимое /data внутри контейнера аналитика"
    echo "  ./run.sh report_server      - запустить nginx с report.html на порту 8080"
    ;;
esac
