# React User Management App

A simple React application to manage users with routing, form validation, and dynamic list rendering.

---

## Features

- React functional components
- React Router navigation
- Add User form with validation
- User List display
- Nested JSON data handling
- Search functionality
- Search with Debouncing
- Remove User feature
- Back Button to navigate to User List
- UI styling with CSS

---

## Project Structure

src/
│
├── component/
│   ├── Home.js
│   ├── List.js
│   ├── AddUser.js
│   ├── AddUser.css
│   └── ListGrid.css
│
├── App.js
├── App.css
└── index.js

---

## Technologies Used

- React
- React Router DOM
- Axios
- CSS

---

## Form Validation Rules

	### First Name & Last Name:
	- Required
	- Maximum 100 characters
	- Only alphabets and spaces allowed
	- No numbers or special characters
	

	### Country:
	- Required

	### Role:
	- Required (Admin / Moderator / User)
	
	### Clear
	- real time error clearing
---

## Installation
npm install

## Start development server
npm start

# App will run on 
http://localhost:3000