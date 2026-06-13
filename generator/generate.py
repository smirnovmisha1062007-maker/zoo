import csv
import random
import os
import sys

NUM_ROWS = 50


COLUMNS = ["animal_name", "species", "age", "weight_kg", "enclosure_zone", "is_predator"]

def generate_row():

    return {
        "animal_name": random.choice([
            "Гоша", "Жора", "Инкмейт", "Патрик", "Вовка", "Пушок",
            "Молочко", "Индус", "Президент", "Валера", "Леха", "Макс"
        ]),
        "species": random.choice([
            "Lion", "Tiger", "Elephant", "Giraffe", "Penguin",
            "Wolf", "Bear", "Zebra", "Cheetah", "Flamingo"
        ]),
        "age": random.randint(1, 30),
        "weight_kg": round(random.uniform(2.5, 600.0), 2),
        "enclosure_zone": random.choice([
            "Africa", "Arctic", "Asia", "Aqua", "Savannah"
        ]),
        "is_predator": random.choice(["yes", "no"]),
    }

OUTPUT_DIR = sys.argv[1] if len(sys.argv) > 1 else "/data"
OUTPUT_FILE = os.path.join(OUTPUT_DIR, "data.csv")

os.makedirs(OUTPUT_DIR, exist_ok=True)

rows = [generate_row() for _ in range(NUM_ROWS)]

with open(OUTPUT_FILE, "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=COLUMNS)
    writer.writeheader()
    writer.writerows(rows)
