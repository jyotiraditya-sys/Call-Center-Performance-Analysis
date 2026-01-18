# 📞 Call Center Performance Analysis

## 📌 Project Overview
This project analyzes a dataset of **5,000 calls** from a customer service center to identify key performance indicators (KPIs) and operational bottlenecks. The goal was to determine why customer satisfaction scores were fluctuating and to spot top-performing agents for training benchmarks.

**Tools Used:** SQL (MySQL/PostgreSQL), Excel
**Dataset:** 5,000 records of call data (Q1 2021)

---

## 🔍 Key Business Questions
1. **Operational Health:** What is the overall volume and abandonment rate?
2. **Agent Performance:** Who are the top agents based on satisfaction and resolution?
3. **Topic Analysis:** Which call topics yield the lowest customer satisfaction?
4. **Efficiency:** Does speed of answer correlate with higher satisfaction ratings?

---

## 📊 Summary of Insights

### 1. High Abandonment Rate Detected
* **Finding:** Out of 5,000 calls, **18.9% (946 calls)** were abandoned (unanswered).
* **Impact:** Nearly 1 in 5 customers hang up before reaching an agent, representing a significant loss in service opportunity.

### 2. Top Performing Agents
* **Martha** and **Dan** are the top performers, consistently achieving satisfaction ratings above **3.45/5.0**.
* **Action:** Their call handling techniques should be analyzed and used to train lower-performing agents.

### 3. "Technical Support" Struggles
* **Finding:** While "Streaming" calls are long, customers leave satisfied (2.82). However, **"Technical Support"** calls have the **lowest satisfaction (2.70)** despite average handling times.
* **Recommendation:** Technical support agents may require upskilling or better knowledge base tools.

---

## 💻 SQL Analysis Code

Below are the key queries used to derive these insights.

### 1. Calculating Overall KPIs
```sql
SELECT 
    COUNT(*) as total_calls,
    SUM(CASE WHEN answered_yn = 'Y' THEN 1 ELSE 0 END) as calls_answered,
    SUM(CASE WHEN answered_yn = 'N' THEN 1 ELSE 0 END) as calls_abandoned,
    ROUND(AVG(satisfaction_rating), 2) as avg_satisfaction_score
FROM call_center;
