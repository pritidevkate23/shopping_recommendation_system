<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>pkSmartMarket Ecommerce</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
background:#f1f3f6;
font-family:Arial;
}

.navbar{
background:#2874f0;
}

.navbar-brand{
color:white;
font-size:22px;
font-weight:bold;
}

.nav-link{
color:white !important;
margin-left:15px;
}

.card{
border:none;
border-radius:10px;
transition:0.3s;
overflow:hidden;
}

.card:hover{
transform:translateY(-6px);
box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

.product-img{
height:180px;
object-fit:contain;
padding:10px;
background:white;
}

.price{
font-size:18px;
font-weight:bold;
color:#388e3c;
}

.oldprice{
text-decoration:line-through;
color:gray;
font-size:14px;
margin-left:5px;
}

.discount{
color:#388e3c;
font-size:14px;
font-weight:600;
}

.rating{
background:#388e3c;
color:white;
padding:2px 6px;
border-radius:4px;
font-size:13px;
}

</style>

</head>

<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg">
<div class="container">

<a class="navbar-brand">TechHub Store</a>

<input class="form-control w-50" type="search" placeholder="Search footwear">

<ul class="navbar-nav">

<li class="nav-item">
<a class="nav-link btn btn-light text-dark px-3">Login</a>
</li>

<li class="nav-item">
<a class="nav-link">🛒 Cart</a>
</li>

</ul>

</div>
</nav>


<!-- Products -->

<div class="container mt-4">

<h3 class="mb-4">Trending Footwear</h3>

<div class="row g-4">

<!-- Shoes -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/shoes.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-primary mb-2">Shoes</span>
<h6>Nike Running Shoes</h6>
<span class="price">₹2999</span>
<span class="oldprice">₹3999</span>
<p class="discount">25% Off</p>
<span class="rating">4.5 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Sneakers -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/OIP.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-success mb-2">Sneakers</span>
<h6>Casual White Sneakers</h6>
<span class="price">₹1999</span>
<span class="oldprice">₹2999</span>
<p class="discount">33% Off</p>
<span class="rating">4.4 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Sandals -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/sandles23.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-warning text-dark mb-2">Sandals</span>
<h6>Women Stylish Sandals</h6>
<span class="price">₹999</span>
<span class="oldprice">₹1499</span>
<p class="discount">33% Off</p>
<span class="rating">4.3 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Slippers -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/sandles1.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-info mb-2">Slippers</span>
<h6>Comfort Flip Flops</h6>
<span class="price">₹499</span>
<span class="oldprice">₹799</span>
<p class="discount">38% Off</p>
<span class="rating">4.1 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Formal Shoes -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/shoes.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-danger mb-2">Formal</span>
<h6>Leather Formal Shoes</h6>
<span class="price">₹2499</span>
<span class="oldprice">₹3499</span>
<p class="discount">29% Off</p>
<span class="rating">4.6 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Boots -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/boots.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-secondary mb-2">Boots</span>
<h6>Winter Leather Boots</h6>
<span class="price">₹3499</span>
<span class="oldprice">₹4999</span>
<p class="discount">30% Off</p>
<span class="rating">4.7 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Heels -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/womensandal.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-dark mb-2">Heels</span>
<h6>Women High Heels</h6>
<span class="price">₹1499</span>
<span class="oldprice">₹2299</span>
<p class="discount">35% Off</p>
<span class="rating">4.4 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Sports Shoes -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/OIP.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-primary mb-2">Sports</span>
<h6>Adidas Sports Shoes</h6>
<span class="price">₹2799</span>
<span class="oldprice">₹3799</span>
<p class="discount">26% Off</p>
<span class="rating">4.5 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Loafers -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/sportshoose.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-success mb-2">Loafers</span>
<h6>Men Casual Loafers</h6>
<span class="price">₹1799</span>
<span class="oldprice">₹2499</span>
<p class="discount">28% Off</p>
<span class="rating">4.3 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Flip Flops -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/flipflop.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-info mb-2">Flip Flops</span>
<h6>Comfort Beach Flip Flops</h6>
<span class="price">₹399</span>
<span class="oldprice">₹699</span>
<p class="discount">42% Off</p>
<span class="rating">4.1 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Canvas -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/canvasshoose.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-warning text-dark mb-2">Canvas</span>
<h6>Classic Canvas Shoes</h6>
<span class="price">₹999</span>
<span class="oldprice">₹1499</span>
<p class="discount">33% Off</p>
<span class="rating">4.2 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

</div>
</div>

</body>
</html>