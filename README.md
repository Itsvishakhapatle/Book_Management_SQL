# Book_Management_SQL
Books Management System using SQL — A relational database project that manages books, members, and issue records. It includes features like tracking available inventory, identifying overdue books, and enforcing data integrity using constraints and triggers.
# 📚 Books Management System (SQL Project - Day 5)

## 🚀 Overview
This project is a **Books Management System** built using SQL.  
It simulates a real-world library system where books can be issued, returned, and tracked efficiently.

---

## 🗂️ Database Structure

### 1. Books Table
Stores all book-related details:
- Book ID (Primary Key)
- Title
- Author
- Category
- Total Copies
- Available Copies

### 2. Members Table
Stores library member information:
- Member ID (Primary Key)
- Name
- Email (Unique)
- Join Date
- Status (Active / Inactive)

### 3. Book Issue Table
Tracks issued books:
- Issue ID (Primary Key)
- Book ID (Foreign Key)
- Member ID (Foreign Key)
- Issue Date
- Due Date
- Return Date

---

## ⚙️ Features Implemented

✅ Create and manage database  
✅ Add books and members  
✅ Issue and return books  
✅ Track available copies  
✅ Delete inactive members  
✅ Prevent issuing unavailable books using **Trigger**  

---

## 🔥 Advanced SQL Concepts Used

- Joins (INNER JOIN)
- Aggregation (SUM, COUNT)
- Group By & Order By
- Subqueries
- Constraints (Primary Key, Foreign Key, Unique)
- Trigger for validation

---

## 📊 Key Queries

- Total available books
- Currently issued books
- Overdue books
- Most borrowed books
- Members with delayed returns

---

## 🛡️ Trigger Implementation

A trigger ensures:
> ❌ Book cannot be issued if no copies are available

---

## 📈 Business Problem Solved

This system helps:
- Manage library inventory efficiently
- Track issued and overdue books
- Improve accountability of members
- Automate validation using triggers

---

## 🧠 Learning Outcome

- Hands-on experience with SQL database design
- Real-world problem-solving using queries
- Understanding relational database concepts
- Implementing triggers for data integrity

---

## 📌 Conclusion

This project demonstrates how SQL can be used to build a **complete backend system** for managing a library efficiently.

---

⭐ If you like this project, feel free to star the repo!
