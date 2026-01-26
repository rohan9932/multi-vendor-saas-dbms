# 📦 Multi-Vendor E-Commerce SaaS – Database Design & SQL Implementation

## 📖 Project Overview

This project is based on **DBMS** and focuses on designing and implementing the **database layer** for a **Multi-Vendor E-Commerce SaaS Application**. This project is for practicing the basic dbms and sql concepts.

The system allows multiple vendors to register, subscribe to plans, list products, and sell them to customers. Customers can place orders that may include products from multiple vendors, make payments, and track order status.

The objective of this project is to design an ERD, convert it into a relational schema, and implement the database using SQL.

---

## 🧩 System Description

### 👤 Vendor
- Business Name  
- Contact Person  
- Email  
- Phone Number  
- Business Address  
- Subscription Plan  

A vendor can list multiple products and can subscribe to **only one plan at a time**.

---

### 📦 Product
- Product Name  
- Description  
- Price  
- Stock Quantity  
- Status (Active / Inactive)  

Rules:
- Each product belongs to **one vendor**
- A product can belong to **multiple categories**

---

### 🗂️ Category
- Category Name  
- Description  

Rules:
- A category can have **multiple products**
- Product–Category is a **many-to-many (M:N)** relationship

---

### 👥 Customer
- Name  
- Email  
- Phone Number  
- Address  

A customer can place **multiple orders**.

---

### 🛒 Order
- Order Date  
- Total Amount  
- Order Status  

Rules:
- A single order may contain products from **multiple vendors**

---

### 📑 OrderItem
Tracks individual products within an order:
- Quantity  
- Unit Price  
- Subtotal  

Acts as a **bridge table** between Orders and Products.

---

### 💳 Payment
- Payment ID  
- Payment Method (Card, Bkash, PayPal, Cash on Delivery)  
- Amount  
- Payment Date  
- Payment Status  

Each order must have exactly **one payment**.

---

### 📋 Subscription Plan
- Plan Name  
- Price  
- Duration  
- Features  

A vendor can subscribe to **only one subscription plan**.

---

## 🧠 Assignment Tasks

### 🔹 Part A: ERD & Database Design
1. Design an ERD diagram with proper relationships and cardinalities (1:1, 1:N, M:N).
2. Convert the ERD into a relational schema with primary and foreign keys.

---

### 🔹 Part B: SQL DDL (Table Creation)
3. Create the Vendor table with a foreign key reference to SubscriptionPlan.
4. Handle the M:N relationship between Product and Category using a junction table.

---

### 🔹 Part C: SQL DML (Insert / Update / Delete)
5. Insert a vendor named **SmartTech Ltd.** under the **Basic** subscription plan.
6. Insert a product **Laptop** under the **Electronics** category for SmartTech Ltd.
7. Update the stock quantity of **Laptop** to 15.
8. Delete a customer whose email is **oldcustomer@gmail.com**.

---

### 🔹 Part D: SQL Queries (DQL)
9. Display all vendors with their subscription plan name and price.
10. List all products under the **Electronics** category.
11. Show all orders placed by customer **Karim Uddin**.
12. Display payment details for **order_id = 1**.
13. Find the **top 5 best-selling products** based on total quantity sold.

---

## 🛠️ Tools Used
- ERD Tool: DrawSQL
- Database: MySQL
- Version Control: Git & GitHub  


