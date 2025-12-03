# 📘 **Data Analyst Assignment**

This repository contains SQL queries, Excel-based data analysis, and Python scripts designed to solve common data engineering and data analytics problems.
The project is organized into the following sections:

```
Data_Analyst_Assignment/
│
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql
│   ├── 02_Hotel_Queries.sql
│   ├── 03_Clinic_Schema_Setup.sql
│   └── 04_Clinic_Queries.sql
│
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx
│
├── Python/
│   ├── 01_Time_Converter.py
│   └── 02_Remove_Duplicates.py
│
└── README.md
```

---

# 🏨 **Section A – Hotel Management System (SQL)**

### **1. Populate user-wise last booked room**

Use subqueries and ordering by booking date to fetch each user's latest booking.

### **2. Get booking-wise total billing amount**

Join booking, billing, and item tables to compute total bill amount for each booking in November 2021.

### **3. Filter bills with amount > 1000 from October 2021**

Simple filter based on bill date and total amount.

### **4. Most and least ordered item per month (2021)**

Aggregate item quantities month-wise and use ranking functions.

### **5. Users with second-highest bill value per month**

Compute monthly bill totals and apply RANK() or DENSE_RANK().

All queries are included in **02_Hotel_Queries.sql**.

---

# 🏥 **Section B – Clinic Management System (SQL)**

### **1. Revenue from each sales channel**

Group clinic sales by `sales_channel` and sum revenue.

### **2. Top 10 most valuable customers (year-wise)**

Aggregate revenue per customer and filter top 10.

### **3. Month-wise revenue, expense, and profit**

Combine clinic_sales and expenses using month grouping:

* Revenue = SUM(sales.amount)
* Expense = SUM(expenses.amount)
* Profit = Revenue - Expense
* Status = “Profitable” / “Not-Profitable”

### **4. Most profitable clinic per city per month**

Group by city, clinic, and month; use ranking.

### **5. Second least profitable clinic per state per month**

Rank clinics ascending by profit and pick rank = 2.

Queries provided in **04_Clinic_Queries.sql**.

---

# 📊 **Section C – Ticket Analysis (Excel + Python)**

Workbook: **Ticket_Analysis.xlsx**
Contains:

* `ticket` sheet
* `feedbacks` sheet

### **Task 1: Populate `ticket_created_at` in feedbacks**

Match each feedback entry to the ticket with:

* same `cms_id`
* the closest `created_at` that occurred **on or before** `feedback_at`

Done in Python using `merge_asof()`.

### **Task 2: Outlet-wise ticket counts**

Two counts computed:

* **Same-day closure** → created and closed on same date
* **Same-hour closure** → created and closed within the same hour

Output sheets created:

* `feedbacks` (updated)
* `outlet_counts`
* `ticket_matches` (debugging)

Script saved as **process_tickets.py**.

---

# 🐍 **Section D – Python Mini Programs**

### **1. Time Converter (`01_Time_Converter.py`)**

Converts minutes into hours and minutes.

**Example:**

* `130 → "2 hrs 10 minutes"`
* `110 → "1 hr 50 minutes"`

```python
def convert_minutes(minutes):
    hours = minutes // 60
    mins = minutes % 60
    return f"{hours} hr{'s' if hours!=1 else ''} {mins} minute{'s' if mins!=1 else ''}"
```

---

### **2. Remove Duplicates from a String (`02_Remove_Duplicates.py`)**

Loops through characters and builds a unique-string result.

```python
def remove_duplicates(text):
    unique = ""
    for ch in text:
        if ch not in unique:
            unique += ch
    return unique
```

---

# ⚙️ **How to Run in VS Code**

### **Step 1: Install Python Libraries**

```
pip install pandas openpyxl
```

### **Step 2: Run Python Scripts**

```
python Python/01_Time_Converter.py
python Python/02_Remove_Duplicates.py
python process_tickets.py
```

### **Step 3: View Excel**

Install VS Code extension:

* **Excel Viewer** (GrapeCity)

---

# ✅ **Conclusion**

This assignment demonstrates SQL schema design, complex analytical queries, data transformation with Python, and multi-sheet Excel processing.
The project structure is modular and easy to extend.

---

