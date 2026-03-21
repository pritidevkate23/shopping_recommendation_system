function searchByName(str)
{
    let xhttp = new XMLHttpRequest();

    xhttp.onreadystatechange = function()
    {
        if (this.readyState == 4 && this.status == 200)
        {
            let tableBody = document.getElementById("tbody");
            tableBody.innerHTML = "";

            let jsonArr = JSON.parse(this.responseText);

            let index = 1;

            jsonArr.forEach(product =>
            {
                let tr = document.createElement("tr");

                // SR NO
                let colSr = document.createElement("td");
                colSr.innerHTML = index++;
                tr.appendChild(colSr);

                // PRODUCT NAME
                let colName = document.createElement("td");
                colName.innerHTML = product.pname;
                tr.appendChild(colName);

                // PRICE
                let colPrice = document.createElement("td");
                colPrice.innerHTML = "₹ " + product.price;
                tr.appendChild(colPrice);

                // CATEGORY
                let colCat = document.createElement("td");
                colCat.innerHTML = product.cname;
                tr.appendChild(colCat);

                // DESCRIPTION
                let colDesc = document.createElement("td");
                colDesc.innerHTML = product.description;
                tr.appendChild(colDesc);

                // IMAGE
                let colImg = document.createElement("td");
                colImg.innerHTML = "<img src='img/" + product.image + "' width='60' height='60' style='border-radius:5px'>";
                tr.appendChild(colImg);

                // STOCK
                let colStock = document.createElement("td");
                colStock.innerHTML = product.stock;
                tr.appendChild(colStock);

                // DATE
                let colDate = document.createElement("td");
                colDate.innerHTML = product.create_date;
                tr.appendChild(colDate);

                // 🔥 ACTION COLUMN (BOTH BUTTONS)
                let actionTd = document.createElement("td");

                // UPDATE BUTTON
                let updBtn = document.createElement("a");
                updBtn.innerHTML = "<i class='fa fa-pen'></i> Update";
                updBtn.className = "btn btn-success btn-sm me-2";
                updBtn.href = "updProduct?pid=" + product.pid;

                // DELETE BUTTON
                let delBtn = document.createElement("a");
                delBtn.innerHTML = "<i class='fa fa-trash'></i> Delete";
                delBtn.className = "btn btn-danger btn-sm";
                delBtn.href = "delProduct?pid=" + product.pid;
                delBtn.onclick = function() {
                    return confirm("Are you sure?");
                };

                // ADD BOTH BUTTONS IN SAME COLUMN
                actionTd.appendChild(updBtn);
                actionTd.appendChild(delBtn);

                tr.appendChild(actionTd);

                tableBody.appendChild(tr);
            });
        }
    };

    xhttp.open("GET", "searchProduct?name=" + str, true);
    xhttp.send();
}