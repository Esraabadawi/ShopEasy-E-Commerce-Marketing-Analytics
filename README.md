# ShopEasy | End-to-End E-Commerce Marketing & Conversion Analytics

![SQL Server](https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoft-sql-server&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)

## Business Problem
**ShopEasy**, an online sports retail business, has experienced declining customer engagement and conversion rates despite running multiple online marketing campaigns. This project delivers an end-to-end data pipeline and interactive Power BI dashboard to diagnose root causes across the marketing funnel, customer journey, and customer feedback (2023–2025).

**Core Objectives:**
1. Identify why customer engagement is declining.
2. Pinpoint where and why visitors drop off before purchasing.
3. Evaluate marketing campaign & content efficiency.
4. Analyze customer reviews using Python to understand sentiment and hidden friction points.

---

## Tech Stack & Architecture
* **SQL Server :** Data profiling, sanity checks (nulls, duplicates, logic validation), and building a Star Schema view layer (`Dim_Products`, `Dim_Customers`, `Fact_Customer_Journey`, `Fact_Engagement`, `Fact_Reviews_Sentiment`, `Dim_Date`).
* **Python (`pandas`, `nltk`, `sqlalchemy`, `pyodbc`):** Automated ETL connecting to SQL Server, performing **Hybrid Sentiment Analysis** combining **VADER NLP** with normalized star ratings to catch contradictory feedback (`Mixed` sentiment), and writing enriched results back to SQL Server (`Fact_Reviews_Sentiment`).
* **Power BI & DAX:** Star Schema data modeling, custom Time Intelligence (`YoY %` changes), dynamic conditional formatting, and a 4-page interactive dashboard.

---

## Dashboard Structure
1. **Executive Overview:** High-level KPIs, YoY trends, overall funnel, campaigns & posts, and sentiment split.
2. **Journey & Conversion:** Multi-year conversion trends (2023–2025), price-tier drill-downs, country performance, and age/gender segmentation.
3. **Marketing & Engagement:** Campaign views trajectory, content type effectiveness, campaign-level matrix (20 campaigns), and price-tier reach.
4. **Customer Feedback & Sentiment:** Rating trends, product sentiment vs. conversion matrix, rating-by-sentiment breakdown, and an interactive Review Explorer.

---

## Key Business Insights

### 1. Funnel & Conversion Bottlenecks
* **Severe Checkout Drop-off:** Out of **1,035** Homepage Views, **774 (75%)** reached Checkout, yet only **198** completed a purchase (**26% Checkout Conversion / 74% Checkout Drop-off**).
* **Conversion Erosion (2023–2025):** Peak seasonal months degraded significantly from 2023 to 2025 (e.g., **January:** `43%` → `19%`; **July:** `30%` → `6%`; **November:** `35%` → `14%`), while **September** shifted from the weakest month in 2023 (`7%`) to the strongest in 2025 (`28%`).
* **Geographic & Demographic Gaps:** **UK (`24%`)** leads conversion, whereas **Sweden (`9%`)** trails at less than half the `19%` overall average. **Males aged 18–25** convert at **`33%`**, while **Females 18–25 (`9%`)** and **Males 50+ (`9%`)** underperform sharply.

### 2. Marketing & Reach Collapse
* **Audience Reach Decline:** Monthly campaign views plummeted year-over-year from **~600K/month (2023)** to **300–400K (2024)** and **100–200K (2025)** despite All **20 campaigns** ran continuously across all 3 years, and posting volume actually **increased by 7.7%** (`1,480` posts in 2023 → `1,594` in 2025).
* **Uniform Efficiency, Falling Volume:** `CTR` (`~20%`) and `Engagement Rate` (`~24%`) remained nearly flat across all 20 campaigns—proving the issue is **reach/audience fatigue**, not clickability.
* **Content & Price-Tier Misallocation:** **Blogs (`142K` likes)** and **Social Media (`139K`)** outperform **Newsletters (`115K`)**. Meanwhile, the **Mid-Range ($100–$250)** tier receives the lowest marketing exposure (`3.06M` views) and visits (`280`) despite holding the **highest average rating (`3.73`)** and **lowest negative sentiment (`15%`)**.

### 3. Customer Feedback & Price Sensitivity
* **Product Quality Is NOT the Root Cause:** Average rating (`3.69`) and sentiment distribution (**63% Positive, 20% Neutral, 16.5% Negative, 0.5% Mixed**) remained stable across 2023–2025.
* **High Rating ≠ High Conversion:** *Swim Goggles* holds the 2nd highest rating (`3.84`) yet the lowest conversion (`11%`), whereas *Ski Boots* converts at `34%` with a `3.73` rating.
* **Price Sensitivity Exposed by Hybrid NLP:** Most `Mixed` reviews (Low rating paired with Neutral VADER text) cite price concerns (e.g., *"Good Quality but could be cheaper"*), aligning directly with the **`63%` overall drop-off** in the **Premium (`>$250`)** tier.

---

## Recommendations
1. **Fix Checkout Friction (Highest Impact):** Streamline checkout steps, display shipping fees earlier in the funnel, and introduce flexible payment/installment options—especially for **Premium (`>$250`)** items.
2. **Reallocate Marketing Budget:** Shift spend away from underperforming **Newsletters** toward **Blogs & Social Media**, refresh creative assets to combat audience fatigue, and scale promotion for the neglected **Mid-Range (`$100–$250`)** products.
3. **Target Underperforming Segments:** Audit localized pricing, shipping, and payment methods in **Sweden (`9%`)** using the **UK (`24%`)** playbook, and launch tailored campaigns for **Females (18–25)** and **Males (50+)**.
4. **Address Price Perception:** Test value-bundling, free-shipping thresholds, or targeted discounts on high-rated, low-converting products like *Swim Goggles*.

---

## Dashboard Previews
**1. Overview**
![Executive Overview](Assets/Overview.png)

**2. Journey & Conversion**
![Journey and Conversion](Assets/Journeys_Analysis.png)

**3. Marketing & Engagement**
![Marketing and Engagement](Assets/Engagement.png)

**4. Customer Feedback & Sentiment**
![Customer Feedback](Assets/Customer_Feedback.png)
