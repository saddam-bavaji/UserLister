import React, {useState,useEffect} from 'react';
import {fetchUsers} from "../services/userService";
import ListGrid from './ListGrid';
import AddUser from './AddUser';
import "../style/ListGrid.css";

function List() {
	const [rawData,setrawData] = useState([]);
	const [showList,setshowList] = useState(true);
	const [refreshCount, setRefreshCount] = useState(0);
	
	const [errors, setErrors] = useState({});
	const [formData, setFormData] = useState({
		userFirstname:'',
		userLastname:'',
		userCountry:'',
		userRole:''
	});
	
	/*==Function for ListGrid Starts Here==*/
	
	useEffect(()=>{		
		loadUsers();// intial function call
	},[])
	
	const loadUsers = async () => {
	  try {
		const users = await fetchUsers();
		setrawData(users);
		//console.log(users)
	  } catch (error) {
		console.error(error);
	  }
	};
	
	const handleRemoveFunc = (item) => {
		const setData = rawData.filter((rawItem)=>rawItem.id != item.id);
		setrawData(setData);
	}
	
	const refreshFunc = () =>{
		loadUsers(); // here we call loadUsers directly to refresh this ListGrid
	}
	
	/*===============ListGrid Ends====================*/

	
	/*==Function for AddUser Starts Here==*/
	
	const addCustomerFunc = () =>{
		setshowList(false);
	}
	
	
	const handleAddFunc = (e) =>{
		e.preventDefault();
		//console.log(formData);
		if (validate()) {						
			const newUser = {
				id: rawData.length + 1,
				firstName: formData.userFirstname,
				lastName: formData.userLastname,
				role: formData.userRole,
				company: {
				  name: "New Company",
				  address: {
					country: formData.userCountry,
				  },
				},
			};
			
			  
			setrawData((prev) => [...prev, newUser]);
			  
			setFormData({
				userFirstname:'',
				userLastname:'',
				userCountry:'',
				userRole:''
			});
			// set back to list
			setshowList(true);
		}
	}
	
	const validate = () => {
		let newErrors = {};
		const nameRegex = /^[A-Za-z\s]+$/;
		
		// First Name
		if (!formData.userFirstname.trim()) {
			newErrors.userFirstname = "First Name is required";
		  } else if (formData.userFirstname.length >= 100) {
			newErrors.userFirstname = "First Name must be less than 100 characters";
		  } else if (!nameRegex.test(formData.userFirstname)) {
			newErrors.userFirstname =
			  "First Name should contain only letters and spaces";
		  }

		// Last Name
		  if (!formData.userLastname.trim()) {
			newErrors.userLastname = "Last Name is required";
		  } else if (formData.userLastname.length >= 100) {
			newErrors.userLastname = "Last Name must be less than 100 characters";
		  } else if (!nameRegex.test(formData.userLastname)) {
			newErrors.userLastname =
			  "Last Name should contain only letters and spaces";
		  }

		// Country
		  if (!formData.userCountry.trim()) {
			newErrors.userCountry = "Country is required";
		  } else if (formData.userCountry.length >= 100) {
			newErrors.userCountry = "Country must be less than 100 characters";
		  } else if (!nameRegex.test(formData.userCountry)) {
			newErrors.userCountry =
			  "Country should contain only letters and spaces";
		  }
		
		// UserRole
		if (!formData.userRole) {
		  newErrors.userRole = "Please select a role";
		}

		setErrors(newErrors);
		return Object.keys(newErrors).length === 0;
	  };
	
	const handleInputChangeFunc =(e)=>{
	  setFormData({
		...formData,
		[e.target.name]: e.target.value,
	  });
	  
	  // Clearing only particular field error 
	  setErrors((prevErrors) => ({
		...prevErrors,
		[e.target.name]: ""
	  }));
	}
	
	const handleBackFunc = (e) =>{
		setshowList(true);
	}
	/*===============AddUser Ends====================*/
	
  return (
    <div className="list-app">
		
		<section style={{display:showList?'block':'none', width:'75%', margin:'0px auto', padding:'10px'}}> 
			 <h2>User List</h2>
			 <div className="button-group" style={{float:'right'}}  >
			 <button onClick={addCustomerFunc} style={{marginLeft:'8px',padding:'16px'}}>Add Customer</button>
			 </div>
			 <ListGrid
				rawData={rawData}
				handleRemoveFunc={handleRemoveFunc}
				refreshFunc={refreshFunc}
			 />
		</section>
		{/** List Section Ends Here **/}
		
		
		{/** Add Section Starts Here **/}
		<section style={{display:showList?'none':'block'}}> 
			<AddUser 
				handleAddFunc={handleAddFunc} 
				handleInputChangeFunc={handleInputChangeFunc} 
				errors={errors} 
				formData={formData} 
			/>
		</section>
		{/** Add Section Ends Here **/}
    </div>
  );
}

export default List;
