# Module 04: Tableau & Data Storytelling
*Cutubka 4aad: Muuqaalaynta Xogta iyo Sheeko-u-sheegidda Xogta (Data Storytelling)*

## Dashboard Design Checklist / Liiska Hubinta Dashboard-ka
When building an executive dashboard in **Tableau Public** using `data/sample_horn_retail_sales.csv`:

1. **Top KPI Cards (Kaadhadhka Halbeegga Sare):**
   - Total Revenue (`SUM(revenue_usd)`)
   - Total Orders (`COUNTD(order_id)`)
   - Average Order Value (`SUM(revenue_usd) / COUNTD(order_id)`)
2. **Core Visuals (Jaantusyada Aasaasiga ah):**
   - **Line Chart:** Monthly Revenue Trend (*Isbeddelka dakhliga bil kasta*)
   - **Horizontal Bar Chart:** Revenue by City (*Hargeisa, Mogadishu, Garowe, Bosaso, Berbera, Kismayo*)
   - **Stacked Bar / Treemap:** Revenue by Product Category & Mobile Money Method (`ZAAD`, `EVC Plus`, `Sahal`)
3. **Interactive Filters (Shaandhooyinka):**
   - Filter by `customer_segment` (`Consumer`, `Small Business`, `Enterprise`) and `order_date`.
4. **Storytelling Rule (Xeerka Sheeko-u-sheegidda):**
   - Every chart title should state the **insight**, not just the variable name (e.g., *"Hargeisa & Mogadishu generate over 50% of total retail revenue"* instead of *"Revenue by City"*).
