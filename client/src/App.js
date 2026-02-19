import React, {useState,useEffect} from 'react';
import axios from "axios";
import { BrowserRouter, Routes, Route, Link } from 'react-router-dom';
import "./style/App.css";

import Home from './component/Home';
import List from './component/List';

function App() {
	
	
  return (
    <div className="App">
		
			<BrowserRouter>
			  {/* Navigation */}
			  <nav>
				<Link to="/">Home</Link> |{" "}
				<Link to="/list">User List</Link> |{" "}
				
			  </nav>

			  {/* Routes */}
			  <Routes>
				<Route path="/" element={<Home />} />
				<Route path="/list" element={<List />} />
				
			  </Routes>
			</BrowserRouter>
    </div>
  );
}

export default App;
