
import pandas as pd

# 1. Load the raw dataset
df = pd.read_csv("retail_sales.csv")

print("Before cleaning:", df.shape)

# 2. Handle missing Category using business logic
df.loc[
    df["Product_Name"] == "Office Chair", "Category"
] = df.loc[
    df["Product_Name"] == "Office Chair", "Category"
].fillna("Furniture")

# 3. Fill missing Profit with the median estimate
profit_median = df["Profit"].median()
df["Profit"] = df["Profit"].fillna(profit_median)

# 4. Remove duplicate records
duplicates = df.duplicated().sum()
df = df.drop_duplicates()

# 5. Fix data types
df["Order_Date"] = pd.to_datetime(df["Order_Date"])
df["Sales"] = pd.to_numeric(df["Sales"])
df["Profit"] = pd.to_numeric(df["Profit"])

# 6. Check negative sales
negative_sales = df[df["Sales"] < 0]
print("Negative sales found:", len(negative_sales))

# 7. Check category names
print("Categories:", df["Category"].unique())

# 8. Validate dates
print("Missing dates:", df["Order_Date"].isnull().sum())

today = pd.Timestamp.today().normalize()
future_dates = df[df["Order_Date"] > today]
print("Future dates found:", len(future_dates))

# 9. Save the cleaned dataset
df.to_csv("cleaned_retail_sales.csv", index=False)

# 10. Display final results
print("Duplicates removed:", duplicates)
print("After cleaning:", df.shape)
print("Remaining missing values:")
print(df.isnull().sum())

print("Cleaned dataset saved successfully!")