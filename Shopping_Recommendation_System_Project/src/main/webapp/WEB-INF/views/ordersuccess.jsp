<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

<style>
body{
    background:#f4f6f9;
}

/* Card */
.success-card{
    max-width:600px;
    margin:80px auto;
    background:white;
    padding:40px;
    border-radius:15px;
    box-shadow:0 6px 20px rgba(0,0,0,0.1);
    text-align:center;
}

/* Icon */
.success-icon{
    font-size:70px;
    color:#28a745;
    margin-bottom:15px;
}

/* Amount */
.amount{
    font-size:28px;
    font-weight:bold;
    color:#28a745;
}

/* Buttons */
.btn-shop{
    background:#2874f0;
    color:white;
    font-weight:600;
}

.btn-shop:hover{
    background:#0d6efd;
}

.btn-order{
    background:#6c757d;
    color:white;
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

<div class="container">

    <div class="success-card">

        <!-- ICON -->
        <div class="success-icon">
            <i class="fa-solid fa-circle-check"></i>
        </div>

        <!-- TITLE -->
        <h2 class="text-success">Order Placed Successfully!</h2>

        <!-- MESSAGE -->
        <p class="text-muted mt-2">
            Thank you for your purchase. Your order has been confirmed.
        </p>

        <!-- TOTAL -->
        <div class="mt-3">
            <span class="amount">₹ ${total}</span>
        </div>

        <!-- EXTRA INFO -->
        <p class="mt-2 text-muted">
            Estimated delivery: 3-5 days 🚚
        </p>

        <!-- BUTTONS -->
        <div class="mt-4 d-flex justify-content-center gap-3">

            <a href="${pageContext.request.contextPath}/UserViewProducts"
               class="btn btn-shop px-4">
               <i class="fa fa-store"></i> Continue Shopping
            </a>

        </div>

    </div>

</div>

<div class="footer">
    © 2026 pkSmartMarket | Secure Shopping Experience
</div>

</body>
</html>