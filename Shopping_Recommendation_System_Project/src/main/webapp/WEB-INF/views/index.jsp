<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TechHub Store</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
<!-- Font Awesome -->
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">

<style>

body{
background:#f1f3f6;
}

/* Navbar */
.navbar{
background:#2874f0;
}

.navbar-brand{
font-weight:bold;
color:white;
}

.nav-link{
color:white !important;
}

/* Category Section */
.category-section{
background:white;
padding:10px;
}

.category-section img{
width:50px;
transition:0.3s;
}

.category-section img:hover{
transform:scale(1.1);
}

/* Product Card */

.product-card{
background:white;
padding:15px;
border-radius:10px;
transition:0.3s;
}

.product-card:hover{
box-shadow:0 0 10px rgba(0,0,0,0.2);
transform:translateY(-5px);
}

.product-img{
height:160px;
object-fit:contain;
}

/* Banner */
.banner img{
width:100%;
border-radius:10px;
}

/* Footer */

.footer{
background:#172337;
color:white;
padding:20px;
margin-top:40px;
}

</style>

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg">
<div class="container">

<a class="navbar-brand" href="design">
<i class="fa-solid fa-cart-shopping"></i>
pkSmartMarket
</a>

<button class="navbar-toggler" data-bs-toggle="collapse"
data-bs-target="#menu">
<span class="navbar-toggler-icon"></span>
</button>

<div class="collapse navbar-collapse" id="menu">

<ul class="navbar-nav ms-auto">

<li class="nav-item">
<a class="nav-link" href="#">Home</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#">Products</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#">Cart</a>
</li>

<li class="nav-item">
<a class="nav-link" href="admin">Login</a>
</li>

</ul>

</div>
</div>
</nav>

<!-- CATEGORY SECTION -->

<div class="container category-section mt-2">

<div class="row text-center g-4">

<div class="col text-center">
    <a href="electronicProduct" class="text-decoration-none">
         <i class="bi bi-cpu fs-1 text-primary"></i>
        <p class="mt-2 fw-semibold text-dark">Electronics</p>
    </a>
</div>

<div class="col text-center">
    <a href="book" class="text-decoration-none">
        <i class="bi bi-book fs-1 text-success"></i>
        <p class="mt-2 fw-semibold text-dark">Book</p>
    </a>
</div>

<div class="col text-center">
    <a href="DressProduct" class="text-decoration-none">
        <i class="bi bi-bag fs-1 text-danger"></i>
        <p class="mt-2 fw-semibold text-dark">Clothing</p>
    </a>
</div>

<div class="col text-center">
    <a href="footware" class="text-decoration-none">
        <i class="bi bi-shop fs-1 text-warning"></i>
        <p class="mt-2 fw-semibold text-dark">Footwear</p>
    </a>
</div>


<div class="col text-center">
    <a href="Bags" class="text-decoration-none">
        <i class="bi bi-handbag fs-1 text-info"></i>
        <p class="mt-2 fw-semibold text-dark">Bags</p>
    </a>
</div>

<div class="col text-center">
    <a href="beauty" class="text-decoration-none">
        <i class="bi bi-stars fs-1 text-secondary"></i>
        <p class="mt-2 fw-semibold text-dark">Beauty</p>
    </a>
</div>

</div>

</div>

<!-- HERO BANNER -->

<div class="container banner mt-3">
<img src="${pageContext.request.contextPath}/images/bannerSelll.png">
</div>

<!-- TRENDING PRODUCTS -->

<div class="container mt-4">

<h4 class="mb-3">Trending Products</h4>

<div class="row g-3">

<!-- PRODUCT 1 -->

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/Laptop.jpg" class="product-img">

<h6>Laptop</h6>

<p>

<span class="text-success fw-bold">₹45999</span>

<del class="text-muted">₹55999</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>
<!-- PRODUCT 2 -->

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/phones.jpg" class="product-img">

<h6>Smart Phone</h6>

<p>

<span class="text-success fw-bold">₹39999</span>

<del class="text-muted">₹45999</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>

Add to Cart

</button>

</div>

</div>

<!-- PRODUCT 3 -->

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/sandles23.jpg" class="product-img">

<h6>Women Sandals</h6>

<p>
<span class="text-success fw-bold">₹999</span>
<del class="text-muted">₹1999</del>
</p>

<button class="btn btn-warning btn-sm">
<i class="fa fa-shopping-cart"></i>
Add to Cart
</button>

</div>

</div>
<!-- PRODUCT 4 -->
<div class="col-md-3">

<div class="product-card text-center">

<img src="images/Dress1.jpg" class="product-img">

<h6>Women Dress</h6>

<p>

<span class="text-success fw-bold">₹1499</span>

<del class="text-muted">₹2499</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>

<!-- PRODUCT 5 -->

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/tablet1.png" class="product-img">

<h6>Tablet</h6>

<p>

<span class="text-success fw-bold">₹24999</span>

<del class="text-muted">₹29999</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>

<!-- PRODUCT 5 -->

<!-- PRODUCT WOMEN DRESS -->

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/Dress.jpg" class="product-img">

<h6>Women Dress</h6>

<p>

<span class="text-success fw-bold">₹1499</span>

<del class="text-muted">₹2499</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/sandles1.jpg" class="product-img">

<h6>Women Sandals</h6>

<p>
<span class="text-success fw-bold">₹999</span>
<del class="text-muted">₹1999</del>
</p>

<button class="btn btn-warning btn-sm">
<i class="fa fa-shopping-cart"></i>
Add to Cart
</button>

</div>

</div>
<!-- PRODUCT 6 -->

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/Dress2.jpg" class="product-img">

<h6>Women Dress</h6>

<p>

<span class="text-success fw-bold">₹1499</span>

<del class="text-muted">₹2499</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>

<!-- PRODUCT 7 -->

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/Dress3.jpg" class="product-img">

<h6>Women Dress</h6>

<p>

<span class="text-success fw-bold">₹1499</span>

<del class="text-muted">₹2499</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/Dress5.jpg" class="product-img">

<h6>Women Dress</h6>

<p>

<span class="text-success fw-bold">₹1499</span>

<del class="text-muted">₹2499</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>

<!-- PRODUCT 8 -->


<div class="col-md-3">

<div class="product-card text-center">

<img src="images/Dress4.jpg" class="product-img">

<h6>Women Dress</h6>

<p>

<span class="text-success fw-bold">₹1499</span>

<del class="text-muted">₹2499</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>

<!-- PRODUCT 9 -->

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/Dress6.jpg" class="product-img">

<h6>Women Dress</h6>

<p>

<span class="text-success fw-bold">₹1499</span>

<del class="text-muted">₹2499</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>

<!-- PRODUCT 4 -->

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/tv.jpg" class="product-img">

<h6>Smart TV</h6>

<p>

<span class="text-success fw-bold">₹54999</span>

<del class="text-muted">₹69999</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>

Add to Cart

</button>

</div>

</div>


<div class="col-md-3">

<div class="product-card text-center">

<img src="images/bag2.jpg" class="product-img">

<h6>Hand Bag</h6>

<p>

<span class="text-success fw-bold">₹1299</span>

<del class="text-muted">₹1999</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>

<!-- PRODUCT SHOES -->

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/OIP.jpg" class="product-img">

<h6>Sport Shoes</h6>

<p>

<span class="text-success fw-bold">₹1999</span>

<del class="text-muted">₹2999</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>


<div class="col-md-3">

<div class="product-card text-center">

<img src="images/bag3.jpg" class="product-img">

<h6>Hand Bag</h6>

<p>

<span class="text-success fw-bold">₹1299</span>

<del class="text-muted">₹1999</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>

<!-- PRODUCT 2 -->

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/womensandal.jpg" class="product-img">

<h6>Women Sandals</h6>

<p>
<span class="text-success fw-bold">₹999</span>
<del class="text-muted">₹1999</del>
</p>

<button class="btn btn-warning btn-sm">
<i class="fa fa-shopping-cart"></i>
Add to Cart
</button>

</div>

</div>
<!-- PRODUCT 2 -->

<!-- PRODUCT BAG -->

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/bag4.jpg" class="product-img">

<h6>Hand Bag</h6>

<p>

<span class="text-success fw-bold">₹1299</span>

<del class="text-muted">₹1999</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>


<div class="col-md-3">

<div class="product-card text-center">

<img src="images/bag1.jpg" class="product-img">

<h6>Hand Bag</h6>

<p>

<span class="text-success fw-bold">₹1299</span>

<del class="text-muted">₹1999</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>

<!-- PRODUCT SHOES -->

<div class="col-md-3">

<div class="product-card text-center">

<img src="images/shoes.jpg" class="product-img">

<h6>Formal Shoes</h6>

<p>

<span class="text-success fw-bold">₹1999</span>

<del class="text-muted">₹2999</del>

</p>

<button class="btn btn-warning btn-sm">

<i class="fa fa-shopping-cart"></i>
Add to Cart

</button>

</div>

</div>



</div>

</div>

<!-- FOOTER -->

<div class="footer text-center">

<p>© 2026 TechHub Store | All Rights Reserved</p>

</div>

</body>
</html>