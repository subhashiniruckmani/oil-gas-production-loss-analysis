import pandas as pd, random
from pathlib import Path
random.seed(1)
folder = Path(__file__).parent

assets = ["Platform A", "Platform B", "Platform C"]
sources = {"Scheduled maintenance": "Planned", "Inspection": "Planned",
           "Equipment failure": "Unplanned", "Power outage": "Unplanned",
           "Weather": "Unplanned"}
production, losses = [], []

for day in pd.date_range("2025-01-01", "2026-12-29"):
    for asset in assets:
        target = {"Platform A": 12000, "Platform B": 9000, "Platform C": 7000}[asset]
        lost = 0
        if random.random() < 0.15:
            source = random.choices(list(sources), weights=[20, 10, 35, 15, 20])[0]
            lost = random.randint(200, 2500)
            losses.append([day.date(), asset, sources[source], source, lost])
        production.append([day.date(), asset, target, target - lost])

# Add some messy rows on purpose, to practise cleaning
messy = [[r[0], r[1].upper() + " ", r[2], r[3]] for r in random.sample(production, 40)]

pd.DataFrame(production + messy, columns=["Date", "Asset", "Target", "Actual"]
             ).to_csv(folder / "production_raw.csv", index=False)
pd.DataFrame(losses, columns=["Date", "Asset", "Category", "Source", "LostBarrels"]
             ).to_csv(folder / "losses.csv", index=False)
print("Done:", len(production) + len(messy), "production rows,", len(losses), "loss rows")
