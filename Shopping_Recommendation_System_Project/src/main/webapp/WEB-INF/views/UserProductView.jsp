<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Products</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

<script type="text/javascript" src="<c:url value='/resources/JS/ajax2.js' />"></script>
<style>

body{
    background:#f4f6f9;
}

/* Header */
.header{
    background:#2563eb;
    color:white;
    padding:15px 30px;
    border-radius:10px 10px 0 0;
}

/* Card */
.product-card{
    border:none;
    border-radius:12px;
    box-shadow:0 4px 10px rgba(0,0,0,0.08);
    transition:0.3s;
    width:300px;
}

.product-card:hover{
    transform:translateY(-5px);
}

/* Image */
.product-img{
   
    height:360px;
    object-fit:cover;
    border-radius:10px 10px 0 0;
}

/* Price */
.price{
    font-weight:bold;
    color:#16a34a;
    font-size:18px;
}

</style>

</head>
<body>

<div class="container mt-4" style="max-width:1700px;">

    <!-- HEADER -->
    <div class="header d-flex justify-content-between align-items-center">
        <h4><i class="fa fa-box"></i> Browse Products</h4>

        <!-- Search (optional future use) -->
        <input type="text" class="form-control w-25"
               placeholder="Search product..."
               onkeyup="searchByName(this.value)">
    </div>

    <!-- PRODUCT GRID -->
    <div class="row mt-3">

        <c:forEach var="p" items="${productList}">

            <div class="col-md-3 mb-4">

                <div class="card product-card">

                    <!-- IMAGE -->
                    <img src="img/${p.image}" class="product-img">

                    <div class="card-body text-center">

                        <!-- NAME -->
                        <h5>${p.pname}</h5>

                        <!-- CATEGORY -->
                        <p class="text-muted small">${p.cname}</p>

                        <!-- DESCRIPTION -->
                        <p class="small">${p.description}</p>

                        <!-- PRICE -->
                        <p class="price">₹ ${p.price}</p>

                        <!-- BUTTONS -->
                        <div class="d-flex justify-content-center gap-2">

								<a href="addToCart?pid=${p.pid}" class="btn btn-success btn-sm">
									<i class="fa fa-cart-plus"></i> Cart
								</a> 
								
								<a href="addToWishlist?pid=${p.pid}"
                               class="btn btn-warning btn-sm">
                               <i class="fa fa-heart"></i> WishList
                            </a>

                        </div>

                    </div>

                </div>

            </div>

        </c:forEach>

    </div>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>