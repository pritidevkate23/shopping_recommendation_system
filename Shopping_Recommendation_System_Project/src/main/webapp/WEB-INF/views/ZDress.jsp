<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TechHub Ecommerce</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>

body{
    background:#f1f3f6;
    font-family: 'Segoe UI', sans-serif;
}

/* Navbar */
.navbar{
    background:#2874f0;
}

.navbar-brand{
    color:white !important;
    font-size:24px;
    font-weight:bold;
}

.search-box{
    width:50%;
    position:relative;
}

.search-box input{
    border-radius:20px;
    padding-left:40px;
}

.search-box i{
    position:absolute;
    top:10px;
    left:15px;
    color:gray;
}

.nav-link{
    color:white !important;
    margin-left:15px;
}

/* Cards */
.card{
    border:none;
    border-radius:12px;
    transition:0.3s;
}

.card:hover{
    transform:translateY(-6px);
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

.product-img{
    height:180px;
    object-fit:contain;
    padding:10px;
}

.price{
    font-weight:bold;
    color:#2e7d32;
}

.oldprice{
    text-decoration:line-through;
    color:gray;
    font-size:14px;
    margin-left:5px;
}

.discount{
    color:#2e7d32;
    font-size:14px;
}

.rating{
    background:#2e7d32;
    color:white;
    padding:2px 6px;
    border-radius:4px;
}

.btn-cart{
    border-radius:20px;
}

</style>

</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg">
<div class="container">

<a class="navbar-brand">TechHub Store</a>

<div class="search-box">
    <i class="fa fa-search"></i>
    <input class="form-control" type="search" placeholder="Search products...">
</div>

<ul class="navbar-nav">
<li class="nav-item">
<a class="nav-link btn btn-light text-dark px-3">Login</a>
</li>
<li class="nav-item">
<a class="nav-link"><i class="fa fa-shopping-cart"></i> Cart</a>
</li>
</ul>

</div>
</nav>

<!-- Women Dresses -->
<div class="container mt-5">

<h4 class="fw-bold mb-4">👗 Trending Women Dresses</h4>

<div class="row g-4">

<!-- Product 1 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card h-100">
<img src="images/Dress3.jpg" class="product-img">
<div class="card-body d-flex flex-column">
<span class="badge bg-danger mb-2">Fashion</span>
<h6>Floral Summer Dress</h6>
<div>
<span class="price">₹1,499</span>
<span class="oldprice">₹2,499</span>
</div>
<p class="discount">40% Off</p>
<div class="mt-auto d-flex justify-content-between">
<span class="rating">4.3 ★</span>
<button class="btn btn-primary btn-cart btn-sm"><i class="fa fa-cart-plus"></i></button>
</div>
</div>
</div>
</div>

<!-- Product 2 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card h-100">
<img src="images/Dress4.jpg" class="product-img">
<div class="card-body d-flex flex-column">
<span class="badge bg-warning text-dark mb-2">Ethnic</span>
<h6>Anarkali Kurti</h6>
<div>
<span class="price">₹2,199</span>
<span class="oldprice">₹3,499</span>
</div>
<p class="discount">37% Off</p>
<div class="mt-auto d-flex justify-content-between">
<span class="rating">4.5 ★</span>
<button class="btn btn-primary btn-cart btn-sm"><i class="fa fa-cart-plus"></i></button>
</div>
</div>
</div>
</div>

<!-- Product 3 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card h-100">
<img src="images/Dress5.jpg" class="product-img">
<div class="card-body d-flex flex-column">
<span class="badge bg-success mb-2">Casual</span>
<h6>Cotton Maxi Dress</h6>
<div>
<span class="price">₹999</span>
<span class="oldprice">₹1,799</span>
</div>
<p class="discount">44% Off</p>
<div class="mt-auto d-flex justify-content-between">
<span class="rating">4.2 ★</span>
<button class="btn btn-primary btn-cart btn-sm"><i class="fa fa-cart-plus"></i></button>
</div>
</div>
</div>
</div>

<!-- Product 4 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card h-100">
<img src="images/Dress4.jpg" class="product-img">
<div class="card-body d-flex flex-column">
<span class="badge bg-info mb-2">Party</span>
<h6>Evening Gown</h6>
<div>
<span class="price">₹3,999</span>
<span class="oldprice">₹5,999</span>
</div>
<p class="discount">33% Off</p>
<div class="mt-auto d-flex justify-content-between">
<span class="rating">4.6 ★</span>
<button class="btn btn-primary btn-cart btn-sm"><i class="fa fa-cart-plus"></i></button>
</div>
</div>
</div>
</div>

<!-- Product 5 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card h-100">
<img src="images/Dress6.jpg" class="product-img">
<div class="card-body d-flex flex-column">
<span class="badge bg-danger mb-2">Ethnic</span>
<h6>Silk Saree</h6>
<div>
<span class="price">₹2,799</span>
<span class="oldprice">₹4,199</span>
</div>
<p class="discount">33% Off</p>
<div class="mt-auto d-flex justify-content-between">
<span class="rating">4.4 ★</span>
<button class="btn btn-primary btn-cart btn-sm"><i class="fa fa-cart-plus"></i></button>
</div>
</div>
</div>
</div>

<!-- Product 6 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card h-100">
<img src="images/Dress2.jpg" class="product-img">
<div class="card-body d-flex flex-column">
<span class="badge bg-success mb-2">Western</span>
<h6>One Piece Dress</h6>
<div>
<span class="price">₹1,299</span>
<span class="oldprice">₹2,099</span>
</div>
<p class="discount">38% Off</p>
<div class="mt-auto d-flex justify-content-between">
<span class="rating">4.1 ★</span>
<button class="btn btn-primary btn-cart btn-sm"><i class="fa fa-cart-plus"></i></button>
</div>
</div>
</div>
</div>

<!-- Product 7 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card h-100">
<img src="images/Dress.jpg" class="product-img">
<div class="card-body d-flex flex-column">
<span class="badge bg-warning text-dark mb-2">Traditional</span>
<h6>Kurti Palazzo Set</h6>
<div>
<span class="price">₹1,899</span>
<span class="oldprice">₹2,999</span>
</div>
<p class="discount">37% Off</p>
<div class="mt-auto d-flex justify-content-between">
<span class="rating">4.3 ★</span>
<button class="btn btn-primary btn-cart btn-sm"><i class="fa fa-cart-plus"></i></button>
</div>
</div>
</div>
</div>

<!-- Product 8 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card h-100">
<img src="images/Dress1.jpg" class="product-img">
<div class="card-body d-flex flex-column">
<span class="badge bg-primary mb-2">Casual</span>
<h6>Midi Dress</h6>
<div>
<span class="price">₹1,099</span>
<span class="oldprice">₹1,899</span>
</div>
<p class="discount">42% Off</p>
<div class="mt-auto d-flex justify-content-between">
<span class="rating">4.2 ★</span>
<button class="btn btn-primary btn-cart btn-sm"><i class="fa fa-cart-plus"></i></button>
</div>
</div>
</div>
</div>

</div>
</div>

</body>
</html>