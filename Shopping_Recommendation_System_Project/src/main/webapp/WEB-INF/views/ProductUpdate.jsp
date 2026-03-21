
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Product</title>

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
    margin-top:20px;
}

.card{
    border:none;
    border-radius:12px;
}

.card-header{
    background: linear-gradient(45deg,#198754,#28a745);
    color:white;
    font-size:22px;
    font-weight:600;
    padding:18px;
}

.form-label{
    font-weight:600;
}

.product-img{
    width:120px;
    height:120px;
    object-fit:cover;
    border-radius:8px;
    border:1px solid #ccc;
}

</style>

</head>

<body>

<div class="container main-card">

<div class="row justify-content-center">

<div class="col-md-7">

<div class="card shadow-lg">

<div class="card-header text-center">
<i class="fa-solid fa-pen"></i> Update Product
</div>

<div class="card-body p-4">

<form action="updateproduct" method="post" enctype="multipart/form-data" onsubmit="return confirm('Are you sure you want to update this Product?')">

<input type="hidden" name="pid" value="${product.pid}">

<input type="hidden" name="image" value="${product.image}">
<!-- Product Name -->
<div class="mb-3">
<label class="form-label">
<i class="fa-solid fa-tag"></i> Product Name
</label>

<input type="text" name="pname" class="form-control"
value="${product.pname}" required>
</div>

<!-- Price -->
<div class="mb-3">
<label class="form-label">
<i class="fa-solid fa-indian-rupee-sign"></i> Price
</label>

<input type="number" step="0.01" name="price" class="form-control"
value="${product.price}" required>
</div>

<!-- Category -->
<div class="mb-3">
<label class="form-label">
<i class="fa-solid fa-layer-group"></i> Category
</label>

<select name="cid" class="form-select" required>

<c:forEach var="c" items="${catlist}">

<option value="${c.cid}"
<c:if test="${c.cid == product.cid}">selected</c:if>>

${c.cname}

</option>

</c:forEach>

</select>

</div>

<!-- Description -->
<div class="mb-3">
<label class="form-label">
<i class="fa-solid fa-align-left"></i> Description
</label>

<textarea name="description" class="form-control" rows="3">
${product.description}
</textarea>
</div>

<!-- Current Image -->
<div class="mb-3">

<label class="form-label">
<i class="fa-solid fa-image"></i> Current Image
</label>

<br>

<img src="<c:url value='/img/${product.image}'/>" class="product-img">

</div>

<!-- New Image -->
<div class="mb-3">
<label class="form-label">
<i class="fa-solid fa-upload"></i> Change Image
</label>

<input type="file" name="file" class="form-control">
</div>

<!-- Stock -->
<div class="mb-3">
<label class="form-label">
<i class="fa-solid fa-warehouse"></i> Stock Quantity
</label>

<input type="number" name="stock" class="form-control"
value="${product.stock}">
</div>

<div class="d-flex justify-content-between">

<a href="viewProducts" class="btn btn-secondary">
<i class="fa-solid fa-arrow-left"></i> Back
</a>

<button type="submit" class="btn btn-success">
<i class="fa-solid fa-save"></i> Update Product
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

</body>
</html>
```
