import csv

path = "C:/Users/ergel/Downloads/analytics-course/data/raw/olist_order_reviews_dataset.csv"
bad_rows = []
total = 0

with open(path, encoding="utf-8", newline="") as f:
    reader = csv.reader(f)
    header = next(reader)
    print("columns:", len(header), header)
    for i, row in enumerate(reader, start=2):
        total += 1
        if len(row) != len(header):
            bad_rows.append((i, len(row)))

print("records parsed:", total)
print("rows with wrong column count:", len(bad_rows))
print("first 10 bad:", bad_rows[:10])