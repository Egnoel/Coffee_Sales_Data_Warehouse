# ☕ Coffee Sales Data Warehouse

![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?logo=microsoftsqlserver&logoColor=white&style=for-the-badge)
![SSIS](https://img.shields.io/badge/SSIS-0078D4?logo=microsoft&logoColor=white&style=for-the-badge)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi&logoColor=black&style=for-the-badge)

---

## 📌 Project Overview
This project is a **Business Intelligence (BI) solution** for analyzing coffee shop sales.
It uses **SQL Server (DW + SSIS)** for ETL and data storage, and **Power BI** for interactive dashboards.

The solution follows a **star schema** with one fact table and several dimension tables, enabling easy reporting and analytics.

---

## 🏗️ Architecture  

1. **Source Data**  
   - Raw coffee shop transactions (CSV).  
   - Includes: Date, Time, Coffee Name, Price, Payment Method, etc.  

2. **ETL Process (SSIS)**  
   - Data cleansing and transformation.  
   - Surrogate key generation.  
   - Removal of duplicates (via Sort + Remove Duplicates).  
   - Load into **Data Warehouse (SQL Server)**.  

3. **Data Warehouse (Star Schema)**  
   - **FactSales** – transaction-level sales data.  
   - **DimDate** – calendar attributes (date, day, month, year, weekday).  
   - **DimTime** – hour-based attributes (hour, period of the day).  
   - **DimCoffee** – coffee products (name, price).  
   - **DimPayment** – payment methods (cash, card, etc.).  

4. **Analytics Layer (Power BI)**  
   - Interactive dashboards for sales analysis.  
   - KPIs: Total Sales, Transactions, Average Ticket.  
   - Drilldowns by Product, Date, Time, and Payment Method.  

---

## 📊 Data Model  
```
            DimDate
              |
            FactSales
          /    |     \
DimCoffee   DimTime   DimPayment

```
---

## 🚀 ETL Workflow (SSIS)  

1. **Extract** data from source.  
2. **Transform**  
   - Clean missing/invalid records.  
   - Create surrogate keys.  
   - Assign time periods (Morning, Afternoon, Evening, Night).  
   - Deduplicate rows.  
3. **Load**  
   - Populate dimensions first (`DimDate`, `DimTime`, `DimCoffee`, `DimPayment`).  
   - Then load **FactSales** with surrogate key references.  

---

## 📈 Power BI Dashboards  

The report contains several pages:  

- **Overview** – KPIs, sales trend, payment split.  
- **Products** – Top-selling coffees, product contribution.  
- **Time Analysis** – Sales by weekday, month, and time of day.  
- **Payment Methods** – Distribution and trends.  

### 🔹 Example Screenshots  


![Overview Dashboard](./images/home_dashboard.png)  
*Sales Overview Page*  

![Product Dashboard](./images/products_dashboard.png)  
*Top-selling Coffees*  

---

## ⚙️ Tech Stack  

- **SQL Server** – Data Warehouse.  
- **SSIS (SQL Server Integration Services)** – ETL process.  
- **Power BI** – Data visualization.  
- **Visual Studio (SSDT)** – SSIS package development.  

---

## 📦 Deployment  

1. Build and deploy SSIS packages to **SSISDB Catalog**.  
2. Schedule ETL jobs with **SQL Server Agent**.  
3. Connect **Power BI** to the DW (`coffeWh` database).  
4. Refresh dashboards automatically.  

---

## 🔮 Future Improvements  

- Implement Slowly Changing Dimensions (SCD) for price changes.
- Automate refresh with Power BI Service.
- Add customer dimension (for customer behavior analytics).
- Add branch/store dimension if multiple coffee shops are tracked.

---

## 👨‍💻 Author

**Egnoel Neto**

📧 Contact: [egnoel@hotmail.com]

🔗 LinkedIn: [https://www.linkedin.com/in/egnoel-neto/]