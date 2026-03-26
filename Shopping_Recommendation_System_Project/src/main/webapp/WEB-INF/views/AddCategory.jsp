<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Category</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

body{
    background: linear-gradient(135deg,#eef2f7,#d9e4f5);
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.main-card{
    margin-top:90px;
}

.card{
    border:none;
    border-radius:12px;
}

.card-header{
    background: linear-gradient(45deg,#0d6efd,#3a8bfd);
    color:white;
    font-size:22px;
    font-weight:600;
    padding:18px;
    border-top-left-radius:12px;
    border-top-right-radius:12px;
}

.form-label{
    font-weight:600;
}

.btn-primary{
    font-weight:600;
    letter-spacing:0.5px;
}

.btn-secondary{
    font-weight:600;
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

<div class="container main-card">

<div class="row justify-content-center">

<div class="col-md-6">

<div class="card shadow-lg">

<div class="card-header text-center">
<i class="fa-solid fa-layer-group"></i> Add New Category
</div>

<div class="card-body p-4">

<form action="savecategory" method="post">

<div class="mb-3">
<label class="form-label">
<i class="fa-solid fa-tag"></i> Category Name
</label>
<input type="text" name="cname" class="form-control" placeholder="Enter category name" required>
</div>

<div class="d-flex justify-content-between">

<a href="admin" class="btn btn-secondary">
<i class="fa-solid fa-arrow-left"></i> Cancel
</a>

<button type="submit" class="btn btn-primary">
<i class="fa-solid fa-plus"></i> Add Category
</button>

</div>

</form>
<br>
<h5 class="text-center text-success">${msg}</h5>

</div>

</div>

</div>

</div>

</div>

<div class="footer">
    © 2026 pkSmartMarket | Secure Shopping Experience
</div>

</body>
</html>