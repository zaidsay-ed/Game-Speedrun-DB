# 🎮 Game Speedrun & Review Platform

A full-stack web application for tracking, analyzing, and reviewing video game speedruns. The platform enables users to explore game data, submit and verify speedruns, and interact through a structured review system.

---

## 🚀 Overview

This project provides a structured system for managing speedrun data across multiple games and platforms. It supports user-generated content, moderation workflows, and advanced querying for insights into performance trends.

---

## 🧩 Features

* 🏁 **Speedrun Tracking**
  Submit and browse speedruns across different games and categories.

* 🧑‍⚖️ **Moderation System**
  Verified runs and oversight functionality for maintaining data integrity.

* ⭐ **Review System**
  Users can leave ratings and feedback on games.

* 🗂️ **Relational Data Modeling**
  Structured schema for games, users, platforms, speedruns, and reviews.

* 📊 **Advanced Queries**

  * Aggregation (e.g., average ratings, run counts)
  * Filtering and ranking
  * Nested queries and analytical insights

---

## 🛠️ Tech Stack

* **Backend:** Node.js, Express
* **Database:** Oracle SQL
* **Frontend:** HTML, CSS, JavaScript
* **Tools:** Git, SQL Developer / DataGrip

---

## ⚙️ Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/zaidsay-ed/Game-Speedrun-DB.git
cd Game-Speedrun-DB
```

### 2. Install dependencies

```bash
npm install
```

### 3. Configure environment

Create a `.env` file and add your database credentials:

```env
ORACLE_USER=your_user
ORACLE_PASS=your_password
ORACLE_HOST=your_host
ORACLE_PORT=your_port
ORACLE_DBNAME=your_db
```

### 4. Run the server

```bash
node server.js
```

---

## 🗃️ Database Design

The application is built on a normalized relational schema supporting:

* Games and franchises
* Platforms and release relationships
* Users (including moderators)
* Speedruns with verification states
* Reviews and ratings

The design emphasizes data integrity, efficient querying, and scalability.

---

## 📈 Example Queries

* Retrieve games with the highest number of verified speedruns
* Compute average ratings per game
* Identify moderators overseeing all games
* Compare run counts against global averages

---

## 🎯 Key Highlights

* Designed and implemented a relational database schema with normalization principles
* Built backend APIs to support complex query operations
* Integrated user workflows including submission, verification, and review
* Optimized queries using aggregation, joins, and nested subqueries

---

## 📌 Future Improvements

* Authentication and user accounts
* UI enhancements and modern frontend framework integration
* Real-time leaderboard updates
* Deployment with cloud database integration

---

## 🤝 Contributing

Contributions and suggestions are welcome. Feel free to fork the repository and submit a pull request.

---
