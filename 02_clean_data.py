import pandas as pd
from pathlib import Path
folder = Path(__file__).parent

df = pd.read_csv(folder / "production_raw.csv")
print("Rows before:", len(df))

# Fix messy names: extra spaces and capital letters
df["Asset"] = df["Asset"].str.strip().str.title()

# Remove duplicate rows
df = df.drop_duplicates()
print("Rows after:", len(df))

# Check for problems
print("Missing values:", df.isna().sum().sum())
print("Assets:", sorted(df["Asset"].unique()))

df.to_csv(folder / "production_clean.csv", index=False)
