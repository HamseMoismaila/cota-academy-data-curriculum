"""
COTA Academy | Module 03: Python for Data Analysis (EDA)
Cutubka 3aad: Falanqaynta Xogta iyadoo la adeegsanayo Python & Pandas

Run:
    python 03_Python_Data_Analysis/eda_starter.py
"""

from pathlib import Path
import pandas as pd


def run_eda() -> None:
    data_path = Path(__file__).resolve().parent.parent / "data" / "sample_horn_retail_sales.csv"
    df = pd.read_csv(data_path)

    print("=== 1. RAW DATASET AUDIT (Hubinta Xogta Qaydhiin) ===")
    print(f"Rows: {len(df)} | Columns: {len(df.columns)}")
    print("Missing values per column:\n", df.isna().sum()[df.isna().sum() > 0])

    # 2. Data Cleaning (Nadiifinta Xogta)
    # Standardize city casing (e.g., 'hargeisa' -> 'Hargeisa')
    df["city"] = df["city"].str.strip().str.title()

    # Fill missing unit_price_usd using median price of the same product
    df["unit_price_usd"] = df["unit_price_usd"].fillna(
        df.groupby("product")["unit_price_usd"].transform("median")
    )
    # Fill missing units_sold using median units of the same category
    df["units_sold"] = df["units_sold"].fillna(
        df.groupby("category")["units_sold"].transform("median")
    )

    # Feature engineering: Revenue & Month
    df["order_date"] = pd.to_datetime(df["order_date"])
    df["order_month"] = df["order_date"].dt.to_period("M").astype(str)
    df["revenue_usd"] = df["units_sold"] * df["unit_price_usd"]

    print("\n=== 2. REVENUE BY CITY (Wadarta Dakhliga Magaalo Kasta) ===")
    city_summary = (
        df.groupby("city", as_index=False)
        .agg(orders=("order_id", "count"), total_units=("units_sold", "sum"), revenue_usd=("revenue_usd", "sum"))
        .sort_values("revenue_usd", ascending=False)
    )
    print(city_summary.to_string(index=False))

    print("\n=== 3. MONTHLY REVENUE TREND (Isbeddelka Dakhliga Bil Kasta) ===")
    monthly = df.groupby("order_month", as_index=False)["revenue_usd"].sum()
    print(monthly.to_string(index=False))

    print("\n=== 4. PAYMENT METHOD SHARE (Qaybsiga Hababka Lacag-bixinta) ===")
    pay = df.groupby("payment_method", as_index=False)["revenue_usd"].sum().sort_values("revenue_usd", ascending=False)
    pay["share_pct"] = (pay["revenue_usd"] / pay["revenue_usd"].sum() * 100).round(1)
    print(pay.to_string(index=False))


if __name__ == "__main__":
    run_eda()
