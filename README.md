# 🍔 Foodie Express — Online Food Ordering System

A full-stack online food ordering web application built with **Spring Boot, JSP, and MySQL**. Customers can browse a food menu by category, add items to a cart, place orders, and track order status. Admins can manage food items, categories, and view/update incoming orders.

> Built as an academic mini-project (MCA-I, Sem-I, Savitribai Phule Pune University) by **Mohit Patil** and **Sammed Kurde**.

## ✨ Features

**User**
- Registration & login (session-based auth)
- Forgot password flow
- Browse food menu by category
- Add/update/remove items in cart
- Place orders and view order history

**Admin**
- Admin login (separate from user login)
- Add / update / manage food items and categories
- View and manage customer orders

## 🛠️ Tech Stack

- **Backend:** Java 8, Spring Boot 2.7, Spring MVC, Spring Data JPA
- **View layer:** JSP + JSTL (server-rendered views)
- **Database:** MySQL
- **Build tool:** Maven
- **Other:** Log4j2 (logging), Lombok, OpenPDF & Spring Mail (included as dependencies for future invoice/notification features)

## 🏗️ Architecture

Classic layered Spring MVC structure:

```
Controller  →  DAO (Spring Data JPA)  →  MySQL
     ↓
   JSP Views (WEB-INF/view)
```

- `controller/` — handles HTTP requests (User, Admin, Food, Category, Cart, Order)
- `dao/` — Spring Data JPA repositories for each entity
- `model/` — JPA entities (User, Admin, Food, Category, Cart, Orders)
- `hashing/` — password hashing utility
- `utility/` — helper methods & constants

## 🚀 Getting Started

### Prerequisites
- JDK 8+
- Maven
- MySQL Server

### Setup

1. **Clone the repo**
   ```bash
   git clone https://github.com/Mohitx3G/Foodie-Express.git
   cd Foodie-Express
   ```

2. **Create the database**
   ```sql
   CREATE DATABASE online_food_order;
   ```
   Then import the schema/sample data from the `online_food_order/` folder:
   ```bash
   mysql -u root -p online_food_order < online_food_order/online_food_order_admin.sql
   mysql -u root -p online_food_order < online_food_order/online_food_order_category.sql
   mysql -u root -p online_food_order < online_food_order/online_food_order_food.sql
   mysql -u root -p online_food_order < online_food_order/online_food_order_user.sql
   mysql -u root -p online_food_order < online_food_order/online_food_order_cart.sql
   mysql -u root -p online_food_order < online_food_order/online_food_order_orders.sql
   ```

3. **Configure database credentials**

   Update `src/main/resources/application.properties` with your local MySQL username/password:
   ```properties
   spring.datasource.url=jdbc:mysql://localhost:3306/online_food_order
   spring.datasource.username=root
   spring.datasource.password=your_password
   ```

4. **Run the application**
   ```bash
   ./mvnw spring-boot:run
   ```
   App runs at `http://localhost:8080`

## 📌 Notes

- This was built as a learning project during MCA coursework — auth is session-based rather than JWT/OAuth, which is a natural next improvement.
- Sample data in `online_food_order_*.sql` is placeholder/demo data only.

## 👤 Author

**Mohit Patil**
- GitHub: [@Mohitx3G](https://github.com/Mohitx3G)
- Email: mohitrp4413@gmail.com

*Co-developed with Sammed Kurde as part of MCA coursework.*
