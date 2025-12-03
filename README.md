# PlatinumRx Data Analyst Assignment

This repository contains my complete submission for the PlatinumRx Data Analyst Assignment as part of the NxtWave hiring process.

---

## 1. Folder Structure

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

---

## 2. SQL Section

### Hotel Management System
- Created tables: users, bookings, items, booking_commercials.
- Inserted sample data.
- Solved:
  1. Last booked room for each user.
  2. Total billing for November 2021.
  3. Bills in October 2021 with amount greater than 1000.
  4. Month-wise item quantity for 2021.
  5. Month-wise bill ranking for 2021.

### Clinic Management System
- Created tables: clinics, customer, clinic_sales, expenses.
- Inserted sample data.
- Solved:
  1. Revenue by sales channel for 2021.
  2. Top 10 most valuable customers for 2021.
  3. Month-wise revenue, expense, profit, and status.
  4. Most profitable clinic by city for September 2021.
  5. Second least profitable clinic by state for September 2021.

---

## 3. Spreadsheet Section

Workbook: Ticket_Analysis.xlsx

Sheets:
- ticket
- feedbacks
- Summary

Tasks completed:
1. Populated ticket_created_at in feedbacks using INDEX-MATCH.
2. Identified Same Day and Same Hour ticket closures.
3. Created a Summary Sheet with:
   - Total Tickets
   - Total Feedbacks
   - Average Rating
   - Same Day %
   - Same Hour %

---

## 4. Python Section

### 01_Time_Converter.py
- Converts a datetime string into human-readable format.

### 02_Remove_Duplicates.py
- Removes duplicate elements from a list using Python.

---

## 5. Execution Status

- All SQL scripts executed successfully.
- Excel formulas working correctly.
- Both Python programs executed successfully from terminal.

---

## 6. Submitted By

N Sri Vaishnavi  
PlatinumRx Assignment  
NxtWave Hiring Process
