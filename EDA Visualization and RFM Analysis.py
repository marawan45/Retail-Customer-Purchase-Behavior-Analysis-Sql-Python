
# Retail Customer Purchase Behavior Analysis



import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
from datetime import datetime



df = pd.read_csv("data.csv", encoding='latin1')

# Drop missing Customer IDs
df = df.dropna(subset=['CustomerID'])

# Remove negative quantities
df = df[df['Quantity'] > 0]

# Create TotalPrice
df['TotalPrice'] = df['Quantity'] * df['UnitPrice']

# Convert InvoiceDate to datetime
df['InvoiceDate'] = pd.to_datetime(df['InvoiceDate'])

print("✅ Data cleaned successfully!")
print(df.head())

# ============================================================
#  Exploratory Data Analysis


# Total revenue
total_revenue = df['TotalPrice'].sum()
print(f"💰 Total Revenue: ${total_revenue:,.2f}")

# Monthly revenue trend
df['InvoiceMonth'] = df['InvoiceDate'].dt.to_period('M')
monthly_revenue = df.groupby('InvoiceMonth')['TotalPrice'].sum()

plt.figure(figsize=(10,5))
monthly_revenue.plot(kind='line', marker='o')
plt.title('Monthly Revenue Trend')
plt.xlabel('Month')
plt.ylabel('Revenue ($)')
plt.grid(True)
plt.show()

# Top 10 selling products
top_products = df.groupby('Description')['Quantity'].sum().sort_values(ascending=False).head(10)

plt.figure(figsize=(10,5))
sns.barplot(x=top_products.values, y=top_products.index, palette='viridis')
plt.title('Top 10 Selling Products')
plt.xlabel('Total Quantity Sold')
plt.ylabel('Product')
plt.show()

# Top 10 countries by revenue
country_revenue = df.groupby('Country')['TotalPrice'].sum().sort_values(ascending=False).head(10)

plt.figure(figsize=(10,5))
sns.barplot(x=country_revenue.values, y=country_revenue.index, palette='coolwarm')
plt.title('Top 10 Countries by Revenue')
plt.xlabel('Total Revenue ($)')
plt.ylabel('Country')
plt.show()

# ============================================================
#  RFM Analysis (Recency, Frequency, Monetary)


# Reference date (last date in dataset)
reference_date = df['InvoiceDate'].max() + pd.Timedelta(days=1)

rfm = df.groupby('CustomerID').agg({
    'InvoiceDate': lambda x: (reference_date - x.max()).days,  # Recency
    'InvoiceNo': 'nunique',                                   # Frequency
    'TotalPrice': 'sum'                                       # Monetary
}).reset_index()

rfm.columns = ['CustomerID', 'Recency', 'Frequency', 'Monetary']

# Score each metric 1–5
rfm['R_Score'] = pd.qcut(rfm['Recency'], 5, labels=[5,4,3,2,1]).astype(int)
rfm['F_Score'] = pd.qcut(rfm['Frequency'].rank(method='first'), 5, labels=[1,2,3,4,5]).astype(int)
rfm['M_Score'] = pd.qcut(rfm['Monetary'], 5, labels=[1,2,3,4,5]).astype(int)

rfm['RFM_Segment'] = rfm['R_Score'].astype(str) + rfm['F_Score'].astype(str) + rfm['M_Score'].astype(str)
rfm['RFM_Score'] = rfm[['R_Score','F_Score','M_Score']].sum(axis=1)

# Define segments
def segment_customer(row):
    if row['RFM_Score'] >= 12:
        return 'Loyal Customer'
    elif row['RFM_Score'] >= 9:
        return 'Potential Loyalist'
    elif row['RFM_Score'] >= 6:
        return 'At Risk'
    else:
        return 'Lost Customer'

rfm['Segment'] = rfm.apply(segment_customer, axis=1)

# Segment count visualization
plt.figure(figsize=(8,5))
sns.countplot(y='Segment', data=rfm, order=rfm['Segment'].value_counts().index, palette='Spectral')
plt.title('Customer Segmentation by RFM')
plt.xlabel('Number of Customers')
plt.ylabel('Segment')
plt.show()

print("✅ RFM Analysis Completed!")
print(rfm.head())
# Save RFM results
rfm.to_csv("RFM_Segmentation.csv", index=False)