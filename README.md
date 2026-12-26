<p align="center">
  <img src="assets/cota-academy-logo.svg" alt="COTA Academy Logo" width="660"/>
</p>

<h1 align="center">COTA Academy — Data Analytics Curriculum (Somali &amp; English)</h1>

<p align="center">
  <strong>Ku soo dhawoow COTA Academy — Barashada Falanqaynta Xogta!</strong><br/>
  A peer-led, bilingual (<strong>Af-Soomaali &amp; English</strong>) Data Analytics curriculum designed to help Somali-speaking students and aspiring analysts build job-ready skills in <strong>Data Cleaning, SQL, Python (Pandas), and Tableau</strong>.
</p>

---

## 1. Mission & Story / Hadafka iyo Sheekada COTA Academy

Many talented Somali-speaking students want to enter Data Science and Analytics, yet most high-quality learning resources are only available in English and rely on unfamiliar Western business examples.

**COTA Academy** was co-founded in **January 2024** as an independent, peer-led remote training initiative to bridge that gap:
- **Bilingual Instruction (*Waxbarasho Laba-Luuqadle ah*):** Core analytical concepts are explained clearly in **Af-Soomaali** while preserving industry-standard **English** technical terms so learners transition smoothly into global tech teams and university programs.
- **Locally Relatable Data (*Xog Deegaanka La Jaqaadysa*):** Instead of abstract toy datasets, exercises use realistic Horn of Africa retail orders across **Hargeisa, Mogadishu, Garowe, Bosaso, Berbera, and Kismayo**, featuring familiar mobile-money ecosystems (**ZAAD, EVC Plus, Sahal**).
- **Hands-On, Portfolio-First (*Tababar Farsamo*):** Every module ends with a concrete deliverable — cleaned datasets, SQL analytical scripts, Python EDA outputs, and interactive Tableau dashboards.

---

## 2. Complete 8-Week Curriculum / Manhajka 8-da Toddobaad

| Weeks | Module | Topic (English) | Mawduuca (Af-Soomaali) | Key Skills & Deliverables | Folder |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **Weeks 1–2** | **01** | Data Foundations & Cleaning | Aasaaska Xogta & Nadiifinta | Tabular schema design, missing-value audits, casing normalization, duplicate checks, revenue feature creation | [`01_Data_Foundations/`](01_Data_Foundations/) |
| **Weeks 3–4** | **02** | SQL & Relational Querying | Weydiimaha SQL & Keydka Xogta | `SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `CASE`, CTEs (`WITH`), and `RANK()` Window Functions | [`02_SQL_Analytics/`](02_SQL_Analytics/) |
| **Weeks 5–6** | **03** | Python for Data Analysis (EDA) | Python & Falanqaynta Xogta | `pandas` DataFrames, grouped median imputation, datetime parsing, monthly trend & payment-share analysis | [`03_Python_Data_Analysis/`](03_Python_Data_Analysis/) |
| **Weeks 7–8** | **04** | Tableau & Data Storytelling | Muuqaalaynta Xogta & Dashboards | Executive KPI cards, trend lines, regional bar charts, interactive filters, insight-driven titles & capstone presentation | [`04_Tableau_and_Storytelling/`](04_Tableau_and_Storytelling/) |

---

## 3. Practice Dataset Schema / Qaab-dhismeedka Xogta Tababarka

All hands-on labs use [`data/sample_horn_retail_sales.csv`](data/sample_horn_retail_sales.csv) (**25 transactions × 9 columns**), which includes intentional real-world data quality issues for learners to diagnose and fix:

| Column | Type | Description (English) | Sharaxaad (Af-Soomaali) |
| :--- | :--- | :--- | :--- |
| `order_id` | String | Unique transaction identifier (`ORD-1001` – `ORD-1025`) | Lambarka gaarka ah ee dalabka |
| `order_date` | Date | Transaction date (`YYYY-MM-DD`, Jan–Apr 2024) | Taariikhda dalabka la sameeyay |
| `city` | String | Delivery city (contains intentional lowercase entries: `hargeisa`, `mogadishu`) | Magaalada dalabka (waxaa ku jira khaladaad xarfaha ah si loo nadiifiyo) |
| `category` | String | Product category (`Electronics`, `Networking`, `Office Supplies`) | Qaybta alaabta |
| `product` | String | Item sold (e.g., `Solar Power Bank`, `4G WiFi Router`) | Magaca alaabta la iibiyay |
| `units_sold` | Integer | Quantity purchased (*contains 1 intentional missing value in `ORD-1010`*) | Tirada xabbadaha la iibiyay |
| `unit_price_usd` | Float | Price per unit in USD (*contains 1 intentional missing value in `ORD-1020`*) | Qiimaha halkii xabbo (USD) |
| `payment_method` | String | Mobile money platform (`ZAAD`, `EVC Plus`, `Sahal`) | Habka lacag-bixinta |
| `customer_segment` | String | Buyer type (`Consumer`, `Small Business`, `Enterprise`) | Nooca macmiilka |

---

## 4. Quick Start / Sida Loo Bilaabo

### Prerequisites (*Shuruudaha*)
- Python 3.9+ and `pandas` (for Module 03)
- Any SQLite/MySQL client such as DB Browser for SQLite (for Module 02)
- Tableau Public — free desktop/web edition (for Module 04)

### Run the Starter Pipeline
```bash
# 1. Clone the repository
git clone https://github.com/HamseMoismaila/cota-academy-data-curriculum.git
cd cota-academy-data-curriculum

# 2. Install pandas and run the Module 03 EDA script
pip install pandas
python 03_Python_Data_Analysis/eda_starter.py
```

### Expected Output Snapshot
Running `eda_starter.py` automatically audits raw missingness, standardizes city names, imputes missing numeric values using product/category medians, and prints:
- **Revenue by City** (*Hargeisa & Mogadishu lead regional sales*)
- **Monthly Revenue Trend** (*Jan–Apr 2024 progression*)
- **Payment Method Share** (*ZAAD 41.9%, EVC Plus 36.9%, Sahal 21.2%*)

---

## 5. Capstone Project Guide / Mashruuca Gabagabada

To complete the COTA Academy track, learners build an end-to-end **Regional Retail Intelligence Report**:
1. **Clean** `sample_horn_retail_sales.csv` and document every data quality fix in a short markdown log.
2. **Query** the cleaned table in SQL to answer 5 business questions (top cities, top products per category, average order value by payment platform).
3. **Analyze** monthly growth and customer segment trends in Python (`pandas`).
4. **Visualize** the findings in a 1-page interactive **Tableau Public** dashboard with 3 KPI cards and 2 actionable business recommendations.

---

## 6. Bilingual Data Analytics Glossary / Qaamuuska Falanqaynta Xogta

| English Term | Af-Soomaali Explanation |
| :--- | :--- |
| **Dataset** | Ururinta xogta oo u habaysan jadwal (safaf iyo tiirar) |
| **Data Cleaning** | Nadiifinta xogta — ka saarista khaladaadka, nuqullada, iyo meelaha banaan |
| **Missing Values (`NULL` / `NaN`)** | Qiimayaasha maqan ee aan ku jirin jadwalka xogta |
| **Imputation** | Buuxinta qiimayaasha maqan iyadoo la adeegsanayo celcelis (*mean*) ama dhexdhexaad (*median*) |
| **Outlier** | Qiime aad uga fog ama uga duwan xogta inteeda kale |
| **Exploratory Data Analysis (EDA)** | Sahminta iyo fahamka qaabka xogta ka hor inta aan la dhisin moodel |
| **Primary Key** | Aqoonsiga gaarka ah ee saf kasta u diida inuu soo noqnoqdo (tusaale: `order_id`) |
| **Aggregation (`GROUP BY`)** | Ururinta xogta iyadoo la kooxaynayo (tusaale: wadarta iibka magaalo kasta) |
| **Window Function (`RANK() OVER`)** | Xisaabinta kala sarreynta ama wadarta iyadoo aan la tirtirin safafka faahfaahsan |
| **Feature Engineering** | Abuurista tiirar cusub oo waxtar leh (tusaale: `revenue = units_sold × unit_price`) |
| **KPI (Key Performance Indicator)** | Halbeegga cabbiraadda waxqabadka iyo guusha ganacsiga |
| **Dashboard** | Shaashad isku dubbaridan oo muujinaysa jaantusyada iyo natiijooyinka muhiimka ah |
| **Data Storytelling** | U beddelidda tirooyinka sheeko cad oo go'aan-qaadasho ganacsi ku habboon |

---

## 7. Co-Founder & Instructor / Aasaasaha iyo Macallinka

**Hamse Mohamed Ismail**  
*Co-Founder & Data Instructor — COTA Academy (Jan 2024 – Dec 2024, Remote)*  
BSc (Hons) Computer Science (Data Science), Nilai University  

- **GitHub:** [github.com/HamseMoismaila](https://github.com/HamseMoismaila)
- **LinkedIn:** [linkedin.com/in/hamse-mohamed-ds-101410243](https://www.linkedin.com/in/hamse-mohamed-ds-101410243)
- **Portfolio:** [hamze-os-28kt.vercel.app](https://hamze-os-28kt.vercel.app)

---

*© 2024–2026 COTA Academy — Independent Peer-Led Data Analytics Educational Initiative for Somali-Speaking Learners.*
