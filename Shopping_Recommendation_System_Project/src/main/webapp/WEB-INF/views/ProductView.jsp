<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Products</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<script>
var contextPath = "${pageContext.request.contextPath}";
</script>

<script type="text/javascript" src="<c:url value='/resources/JS/ajax2.js' />"></script>

<style>

body{
	background:#f4f6f9;
	font-family:Segoe UI;
}

.card{
	margin-top:30px;
	border:none;
	border-radius:10px;
}

.card-header{
	background:#0d6efd;
	color:white;
	font-size:20px;
	font-weight:bold;
}

.search-box{
	width:300px;
}

.product-img{
	width:70px;
	height:70px;
	object-fit:cover;
	border-radius:5px;
}

</style>

</head>

<body>

<div class="container mt-4">

<div class="card shadow">

<div class="card-header d-flex justify-content-between align-items-center">

<span>
<i class="fa-solid fa-box"></i> Product List
</span>

<input type="text" class="form-control search-box"
placeholder="Search Product..."
onkeyup="searchByName(this.value)">

</div>

<div class="card-body">

<table class="table table-bordered table-hover text-center">

<thead class="table-dark">

<tr>
<th>SR NO</th>
<th>Product Name</th>
<th>Price</th>
<th>Category Name</th>
<th>Description</th>
<th>Image</th>
<th>Stock</th>
<th>Date</th>
<th>Action</th>
</tr>

</thead>

<tbody id="tbody">

<c:if test="${productList.isEmpty()}">
<tr>
<td colspan="10">
<h5 class="text-danger">No Product Found In Database</h5>
</td>
</tr>
</c:if>

<c:forEach var="product" items="${productList}" varStatus="s">

<tr>

<td>${s.count}</td>

<td>
<i class="fa-solid fa-box text-primary"></i>
${product.pname}
</td>

<td>₹ ${product.price}</td>

<td>${product.cname}</td>

<td>${product.description}</td>

<td>
<img src="<c:url value='/img/${product.image}'/>" 
class="product-img">
</td>

<td>${product.stock}</td>

<td>${product.create_date}</td>

<td>
    <div class="d-flex justify-content-center align-items-center gap-2">

        <!-- Delete Button -->
        <a href="${pageContext.request.contextPath}/delProduct?pid=${product.pid}"
           class="btn btn-danger btn-sm px-3"
           onclick="return confirm('Are you sure you want to delete this product?');">
           <i class="fa-solid fa-trash"></i> Delete
        </a>

        <!-- Update Button -->
        <a href="${pageContext.request.contextPath}/updProduct?pid=${product.pid}"
           class="btn btn-success btn-sm px-3">
           <i class="fa-solid fa-pen"></i> Update
        </a>

    </div>
</td>
</tr>

</c:forEach>

</tbody>

</table>

</div>

</div>

</div>

</body>
</html>