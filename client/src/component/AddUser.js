import React, {useState,useEffect} from 'react';
import axios from "axios";
import "../style/AddUser.css";

function AddUser({ handleAddFunc, handleInputChangeFunc, formData, handleBackFunc, errors }) {
	
  return (
    <div className="add-user-container">
		
			<h3>Add User</h3>
			<form>
				<div className="input-field">
					<lable>First Name *</lable>
						<input type="text" name="userFirstname" value={formData.userFirstname} onChange={handleInputChangeFunc} />
					
					  <p className="error">{errors.userFirstname}</p>
					
				</div>
				
				<div className="input-field">
					<lable>Last Name *</lable>
						<input type="text" name="userLastname" value={formData.userLastname} onChange={handleInputChangeFunc} />
					
					  <p className="error">{errors.userLastname}</p>
					
				</div>
				
				<div className="input-field">
					<lable>Country *</lable>
						<input type="text" name="userCountry" value={formData.userCountry} onChange={handleInputChangeFunc} />
					
					  <p className="error">{errors.userCountry}</p>
					
				</div>
				
				<div className="input-field">
					<lable>Role *</lable>
					 <select value={formData.userRole} name='userRole' onChange={handleInputChangeFunc}>
						<option value="">Select Dropdown</option>
						<option value="admin">Admin</option>
						<option value="moderator">Moderator</option>
						<option value="user">User</option>
					  </select>
					  <p className="error">{errors.userRole}</p>
				</div>
				
				  <div className="button-group">
					    <button onClick={handleAddFunc}> Add </button>
						<button onClick={handleBackFunc}> Go Back </button>
					</div>
				  
				  
			</form>
		
    </div>
  );
}

export default AddUser;
