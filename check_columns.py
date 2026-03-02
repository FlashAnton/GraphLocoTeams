import pandas as pd

# Read the Excel file
df = pd.read_excel('Сокольническая рабочий осн.xlsx')

# Print column names and first few rows
print("Columns in the Excel file:")
print(df.columns.tolist())
print("\nFirst few rows of data:")
print(df.head())
