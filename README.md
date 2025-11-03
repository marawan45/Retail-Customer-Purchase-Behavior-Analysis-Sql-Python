# 🛍️ Retail Customer Purchase Behavior Analysis  

## 📖 Overview  
This project explores customer purchase behavior in an online retail store using **SQL** and **Python**.  
The goal is to identify the most profitable customers, best-selling products, and overall purchasing trends.  

Through **data cleaning**, **exploratory analysis**, and **RFM segmentation**, we uncover key insights to improve customer retention and marketing strategies.  

---

## 🧾 Dataset Description  
The dataset contains transactional data from an e-commerce store, including invoices, products, and customer details.  

| Column Name | Description |
|--------------|-------------|
| `InvoiceNo` | Unique invoice number |
| `StockCode` | Product code |
| `Description` | Product name |
| `Quantity` | Number of units purchased |
| `InvoiceDate` | Date and time of purchase |
| `UnitPrice` | Price per unit |
| `CustomerID` | Unique customer identifier |
| `Country` | Country of customer |

---

## ⚙️ Tools & Technologies  
- **SQL** – for data cleaning, aggregation, and segmentation  
- **Python (Pandas, Matplotlib, Seaborn)** – for data exploration and visualization  
- **Jupyter Notebook** – for analysis presentation  
- **Excel / CSV** – data import and inspection  

---

## 🧩 SQL Analysis Workflow  

### 🧹 Data Cleaning  
- Removed missing or invalid `CustomerID` values  
- Filtered out negative quantities and prices  
- Created `TotalPrice = Quantity * UnitPrice`  

### 📊 Business Queries  
- Monthly & daily revenue trends  
- Top 10 products and customers  
- Revenue breakdown by country  
- Average order value per customer  
- Customer retention & repeat purchase time  

### 🔁 RFM Analysis  
Calculated customer segments using:
- **Recency** → Days since last purchase  
- **Frequency** → Number of orders per customer  
- **Monetary** → Total spending  

Customers are classified into segments:
| Segment | Description |
|----------|-------------|
| 💎 Loyal Customer | High RFM score, consistent buyers |
| 🚀 Potential Loyalist | Medium-high engagement |
| ⚠️ At Risk | Irregular or declining activity |
| ❌ Lost Customer | Inactive or churned customers |

---
## Visualization
<img width="1065" height="675" alt="لقطة شاشة 2025-11-03 161552" src="https://github.com/user-attachments/assets/826f8037-bab6-4e68-b496-8a0b22c2c19a" />
## -----------------------
<img width="1175" height="574" alt="لقطة شاشة 2025-11-03 161657" src="https://github.com/user-attachments/assets/c59f0235-e20d-4b29-b224-86f6b15a394e" />
## -----------------------
<img width="1396" height="576" alt="لقطة شاشة 2025-11-03 161735" src="https://github.com/user-attachments/assets/d418e989-7e11-4fea-923d-587174bd9c14" />

## Key Insights

✅ Revenue Trends:
Sales tend to peak during holiday months, indicating strong seasonality.

✅ Top Countries:
Most purchases come from the UK, followed by Germany and France.

✅ Customer Segmentation:
A small group of Loyal Customers contributes to the majority of revenue (Pareto principle).

✅ Products:
A few top-selling products dominate total sales — useful for inventory optimization.

✅ Retention:
Average repeat purchase time helps estimate churn risk and campaign timing. 

## 🧠 Learning Outcomes

Through this project, I learned how to:

Perform data cleaning and transformation in SQL.

Use window functions for ranking and segmentation.

Conduct RFM customer segmentation for marketing analytics.

Visualize key business insights using Python (Pandas, Matplotlib, Seaborn).

Combine SQL and Python for end-to-end data analysis.

## 🌐 Connect With Me

👤 Marwan Eslam
