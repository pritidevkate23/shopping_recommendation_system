<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>View Categories</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<script>
var contextPath = "${pageContext.request.contextPath}";
</script>

<script type="text/javascript" src="<c:url value='/resources/JS/ajax1.js' />"></script>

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

.footer {
    margin-top: 120px;
    padding: 15px;
    text-align: center;
    background: #212529;
    color: white;
}
</style>

</head>

<body>

<!-- 🔷 Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">
    <a class="navbar-brand fw-bold" href="#">
        <i class="fa-solid fa-cart-shopping"></i> pkSmartMarket
    </a>

    <div class="ms-auto">
        <a href="${pageContext.request.contextPath}/UserViewProducts" class="btn btn-outline-light btn-sm me-2">
            <i class="fa-solid fa-store"></i> Products
        </a>
        <a href="${pageContext.request.contextPath}/viewCart" class="btn btn-outline-light btn-sm">
            <i class="fa-solid fa-cart-shopping"></i> Cart
        </a>
    </div>
</nav>


<div class="container mt-4">

<div class="card shadow">

<div class="card-header d-flex justify-content-between align-items-center">

<span>
<i class="fa-solid fa-list"></i> Category List
</span>

<input type="text" class="form-control search-box"
placeholder="Search Category..."
onkeyup="searchByName(this.value)">

</div>

<div class="card-body">

<table class="table table-bordered table-hover text-center">

<thead class="table-dark">

<tr>
<th>SR NO</th>
<th>Category Name</th>

<th>Action</th>
</tr>

</thead>

<tbody id="tbody">
<c:if test="${categoryList.isEmpty()}">
<tr>
<td colspan="4">
<h5 class="text-danger">No Category Found In Database</h5>
</td>
</tr>
</c:if>

<c:forEach var="course" items="${categoryList}" varStatus="s">

<tr>

<td>${s.count}</td>

<td>
<i class="fa-solid fa-tag text-primary"></i>
${course.getCname()}
</td>

<td>

<%-- <a href="${pageContext.request.contextPath}/delCategory?cid=${course.id}" 
   class="btn btn-danger btn-sm">
   <i class="fa-solid fa-trash"></i> Delete
</a> --%>

<a href="${pageContext.request.contextPath}/delCategory?cid=${course.cid}" 
   class="btn btn-danger btn-sm"
   onclick="return confirm('Are you sure to delete this category?')">
   <i class="fa-solid fa-trash"></i> Delete
</a>



<a href="${pageContext.request.contextPath}/upd?cid=${course.cid}&cname=${course.cname}" 
   class="btn btn-success btn-sm">

<i class="fa-solid fa-pen"></i> Update

</a>

</td>

</tr>

</c:forEach>

</tbody>

</table>

</div>

</div>

</div>

<div class="footer">
    © 2026 pkSmartMarket | Secure Shopping Experience
</div>

</body>
</html>