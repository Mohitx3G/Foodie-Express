🍔 Foodie Express — Online Food Ordering System

A full-stack online food ordering web application built with Spring Boot, JSP and MySQL. Customers can browse the food menu by category, add items to a cart, place orders and track order status. Admins can manage food items, categories and incoming orders.

✨ Features

User

• Registration and login (session-based authentication)
• Forgot password flow
• Browse the food menu by category
• Add, update and remove items in the cart
• Place orders and view order history

Admin

• Admin login (separate from user login)
• Add, update and manage food items and categories
• View and manage customer orders

🛠️ Tech Stack

• Backend: Java 8, Spring Boot 2.7, Spring MVC, Spring Data JPA
• View layer: JSP + JSTL (server-rendered views)
• Database: MySQL
• Build tool: Maven
• Other: Log4j2 (logging), Lombok, OpenPDF and Spring Mail (included as dependencies for invoice and notification features)

🏗️ Architecture

Layered Spring MVC structure:

Controller  →  DAO (Spring Data JPA)  →  MySQL
    ↓
JSP Views (WEB-INF/view)
• controller/ — handles HTTP requests (User, Admin, Food, Category, Cart, Order)
• dao/ — Spring Data JPA repositories for each entity
• model/ — JPA entities (User, Admin, Food, Category, Cart, Orders)
• hashing/ — password hashing utility
• utility/ — helper methods and constants

🚀 Getting Started

Prerequisites

• JDK 8+
• Maven
• MySQL Server

Setup

1. Clone the repo
git clone https://github.com/Mohitx3G/Foodie-Express.git
cd Foodie-Express
2. Create the database
CREATE DATABASE online_food_order;
Then import the schema and sample data from the online_food_order/ folder:
mysql -u root -p online_food_order < online_food_order/online_food_order_admin.sql
mysql -u root -p online_food_order < online_food_order/online_food_order_category.sql
mysql -u root -p online_food_order < online_food_order/online_food_order_food.sql
mysql -u root -p online_food_order < online_food_order/online_food_order_user.sql
mysql -u root -p online_food_order < online_food_order/online_food_order_cart.sql
mysql -u root -p online_food_order < online_food_order/online_food_order_orders.sql
3. Configure database credentials
Update src/main/resources/application.properties with your local MySQL username and password:
spring.datasource.url=jdbc:mysql://localhost:3306/online_food_order
spring.datasource.username=root
spring.datasource.password=your_password
4. Run the application
./mvnw spring-boot:run
The app runs at http://localhost:8080.

📝 Notes

• Authentication is session-based, with passwords stored hashed.
• The sample data in online_food_order_*.sql is demo data only.

🗺️ Roadmap

• JWT-based authentication with Spring Security
• Invoice generation and email notifications for orders

👤 Author

Mohit Patil

• GitHub: @Mohitx3G
• Email: mohitrp4413@gmail.com
