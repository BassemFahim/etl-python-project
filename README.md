# 🚀 Python ETL Pipeline Project

## 📌 Overview
This project demonstrates a simple ETL (Extract, Transform, Load) pipeline using Python and SQL.

## 🔧 Tech Stack
- Python (Pandas)
- SQLite
- SQL

## ⚙️ Pipeline Steps
1. Extract data from CSV
2. Transform:
   - Clean currency values
   - Normalize date formats
   - Handle missing values
3. Load into SQLite database

## ▶️ How to Run

```bash
pip install -r requirements.txt
cd src
python main.py



---

# 🧠  BONUS (Add Logging – Optional Upgrade)

Add this inside `main.py`:

```python
import logging

logging.basicConfig(filename="../logs/etl.log", level=logging.INFO)

logging.info("ETL Started")