<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Details</title>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
body{
    background:#f4f6f9;
}

/* Card */
.product-card{
    background:white;
    border-radius:15px;
    padding:20px;
    box-shadow:0 6px 20px rgba(0,0,0,0.08);
}

/* Image */
.product-img{
    width:100%;
    height:410px;
    object-fit:cover;
    border-radius:10px;
}

/* Price */
.price{
    font-size:24px;
    font-weight:bold;
    color:#28a745;
}

/* Old price */
.old-price{
    text-decoration:line-through;
    color:gray;
    margin-left:10px;
}

/* Qty box */
.qty-box{
    width:90px;
}

/* Buttons */
.btn-cart{
    background:#2874f0;
    color:white;
    font-weight:600;
}

.btn-cart:hover{
    background:#0d6efd;
}

.btn-buy{
    background:#fb641b;
    color:white;
    font-weight:600;
}

.btn-buy:hover{
    background:#e5530f;
}

.footer {
    margin-top: 40px;
    padding: 15px;
    text-align: center;
    background: #212529;
    color: white;
}
</style>

</head>

<body>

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


<div class="container mt-5">

    <div class="row">

        <!-- LEFT: IMAGE -->
        <div class="col-md-5">
            <div class="product-card text-center">

					<img src="${pageContext.request.contextPath}/img/${product.image}" 
     class="product-img" alt="Product">

				</div>
        </div>

        <!-- RIGHT: DETAILS -->
        <div class="col-md-7">
            <div class="product-card">

                <h3>${product.pname}</h3>

                <p class="text-muted">${product.cname}</p>

                <!-- Price -->
                <div class="mb-3">
                    <span class="price">₹ ${product.price}</span>
                    <span class="old-price">₹ ${product.price + 200}</span>
                    <span class="badge bg-success ms-2">20% OFF</span>
                </div>

                <!-- Description -->
                <p>
                    ${product.description}
                </p>

                <!-- Stock -->
                <p>
                    <strong>Availability:</strong> 
                    <span class="text-success">In Stock (${product.stock})</span>
                </p>

                <!-- FORM -->
                <form action="${pageContext.request.contextPath}/addToCart" method="get">

                    <input type="hidden" name="pid" value="${product.pid}">

                    <!-- Quantity -->
                    <div class="d-flex align-items-center mb-3">
                        <label class="me-3 fw-bold">Quantity:</label>
                        <input type="number" name="qty" 
                               class="form-control qty-box text-center" 
                               value="1" min="1">
                    </div>

                    <!-- Buttons -->
                    <div class="d-flex gap-3">

                        <button type="submit" class="btn btn-cart w-50">
                            <i class="fa fa-shopping-cart"></i> Add to Cart
                        </button>

                        <a href="${pageContext.request.contextPath}/viewCart" 
                           class="btn btn-buy w-50 text-center">
                            <i class="fa fa-bolt"></i> Buy Now
                        </a>

                    </div>

                </form>

            </div>
        </div>

    </div>

</div>

<div class="footer">
    © 2026 pkSmartMarket | Secure Shopping Experience
</div>
</body>
</html>