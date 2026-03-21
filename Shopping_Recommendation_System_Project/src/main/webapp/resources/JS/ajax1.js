function searchByName(str)
{
	let xhttp=new XMLHttpRequest();

	xhttp.onreadystatechange=function()
	{
		if(this.readyState==4 && this.status==200)
		{
			let tableBody=document.getElementById("tbody");
			tableBody.innerHTML="";

			let jsonArr=JSON.parse(this.responseText);

			jsonArr.forEach(category=>
			{
				let tr=document.createElement("tr");

				let colId=document.createElement("td");
				colId.innerHTML=category.cid;
				tr.appendChild(colId);

				let colName=document.createElement("td");
				colName.innerHTML=category.cname;
				tr.appendChild(colName);

				let delTd=document.createElement("td");
				let delBtn=document.createElement("button");
				delBtn.innerHTML="Delete";
				delBtn.className="btn btn-danger btn-sm";

				delBtn.onclick=function()
				{
					deleteCategory(category.cid);
				};

				delTd.appendChild(delBtn);
				tr.appendChild(delTd);

				let updTd=document.createElement("td");
				let updBtn=document.createElement("button");
				updBtn.innerHTML="Update";
				updBtn.className="btn btn-success btn-sm";

				updBtn.onclick=function()
				{
					updateCategory(category.cid,category.cname);
				};

				updTd.appendChild(updBtn);
				tr.appendChild(updTd);

				tableBody.appendChild(tr);
			});
		}
	};

	xhttp.open("GET","search?name="+str,true);
	xhttp.send();
}