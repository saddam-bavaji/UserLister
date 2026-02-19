import React, {useState,useEffect,useMemo} from 'react';


function ListGrid({rawData,handleRemoveFunc,refreshFunc}) {
	const [search,setSearch] = useState('');
	const [debouncedSearch, setDebouncedSearch] = useState("");
	
	const clearFunc = ()=>{
		setSearch('');
	}
	const refreshSelf = ()=>{
		setSearch('');
		refreshFunc();
	}
	
	 /*== Filtering data (using debounced value and useMemo) ==*/
	  const filteredData = useMemo (()=>{
		  
		 return rawData.filter((item) => {
			if (!debouncedSearch.trim()) return true;
			const fullName = (item.firstName + " " + item.lastName).toLowerCase();

			const company = item.company.name.toLowerCase();
			const role = item.role.toLowerCase();
			const country = item.company.address.country.toLowerCase();

			return (
			  fullName.includes(debouncedSearch.toLowerCase()) ||
			  company.includes(debouncedSearch.toLowerCase()) ||
			  role.includes(debouncedSearch.toLowerCase()) ||
			  country.includes(debouncedSearch.toLowerCase())
			);
		  });
	  },[rawData, debouncedSearch]);


	/*== Checking debouncing here==*/
	useEffect(()=>{
		const timer = setTimeout(() => {
		  setDebouncedSearch(search);
		}, 500); // 500ms delay

		return () => clearTimeout(timer)
	},[search]);
	
		
  return (
    <>
		<div className="search-bar">
			<input type="text" name="search" value={search} placeholder="Search" onChange={(e)=>setSearch(e.target.value)} />
			<div className="button-group">
				<button onClick={clearFunc}>Clear search</button>
				<button onClick={refreshSelf}>Refresh</button>
			</div>
		</div>
		<table>
			<thead>
				<tr>
					<th>S.No</th>
					<th>User ID</th>
					<th>Name</th>
					<th>Company</th>
					<th>Role</th>
					<th>Country</th>
					<th>Feature</th>
				</tr>
			</thead>
			<tbody>
       
		 {
			filteredData.map((item,index)=>{
				return <tr key={index+1}>
							<td>{index+1}</td>
							<td>{item.id}</td>
							<td>{item.firstName +" "+item.lastName}</td>
							<td>{item.company.name}</td>
							<td>{item.role}</td>
							<td>{item.company.address.country}</td>
							<td><button onClick={()=>handleRemoveFunc(item)}>Remove</button></td>
						</tr>	
			})
		 
		 }
		  </tbody>
		 </table>	
    </>
  );
}

export default ListGrid;
