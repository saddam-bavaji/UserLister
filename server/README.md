# User Lister Application

A simple Node.js + Express + MySQL application that fetches user data from a relational database and displays it dynamically using EJS template engine.

---

## Features

- MySQL relational database
- Indexed foreign keys
- Express MVC structure
- EJS dynamic rendering
- Secure MySQL queries (mysql2 with async/await)
- 404 page handling

---

## Project Structure

server/
│
├── controllers/
│ └── userController.js
│
├── routes/
│ └── admin.js
│
├── views/
│ ├── list.ejs
│ └── 404.html
│
├── utils/
│ └── path.js
│
├── database.js
├── index.js
├── package.json
└── README.md

---

## Installation
npm install

---

## Start server
npm start (I have configured this line in package file)
	or
node index.js

---

# App will run on 
http://localhost:5000/

---

## Technologies Used

	- Node.js
	- Express.js
	- MySQL
	- mysql2 (promise-based)
	- EJS template engine

---

## Security

	- Uses prepared statements
	- Foreign key indexing
	- Password hashing (if implemented)
	- No direct SQL concatenation