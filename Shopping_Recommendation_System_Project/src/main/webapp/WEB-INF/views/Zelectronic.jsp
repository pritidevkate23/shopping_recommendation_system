<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TechHub Ecommerce</title>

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

<input class="form-control w-50" type="search" placeholder="Search products">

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

<h3 class="mb-4">Trending Electronics</h3>

<div class="row g-4">

<!-- Laptop -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/Laptop.jpg" class="product-img">
<div class="card-body">

<span class="badge bg-primary mb-2">Laptop</span>

<h6>Dell Inspiron Laptop</h6>

<span class="price">₹45999</span>
<span class="oldprice">₹55999</span>

<p class="discount">18% Off</p>

<span class="rating">4.5 ★</span>

<button class="btn btn-primary w-100 mt-2">Add to Cart</button>

</div>
</div>
</div>


<!-- Phone -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/phones.jpg" class="product-img">
<div class="card-body">

<span class="badge bg-success mb-2">Phone</span>

<h6>Samsung Galaxy S21</h6>

<span class="price">₹39999</span>
<span class="oldprice">₹45999</span>

<p class="discount">13% Off</p>

<span class="rating">4.4 ★</span>

<button class="btn btn-primary w-100 mt-2">Add to Cart</button>

</div>
</div>
</div>


<!-- Keyboard -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/Keyword.jpg" class="product-img">
<div class="card-body">

<span class="badge bg-warning text-dark mb-2">Keyboard</span>

<h6>Logitech Wireless Keyboard</h6>

<span class="price">₹1299</span>
<span class="oldprice">₹1999</span>

<p class="discount">35% Off</p>

<span class="rating">4.2 ★</span>

<button class="btn btn-primary w-100 mt-2">Add to Cart</button>

</div>
</div>
</div>


<!-- Mouse -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/mouse.jpg" class="product-img">
<div class="card-body">

<span class="badge bg-info mb-2">Mouse</span>

<h6>HP Optical Mouse</h6>

<span class="price">₹599</span>
<span class="oldprice">₹999</span>

<p class="discount">40% Off</p>

<span class="rating">4.1 ★</span>

<button class="btn btn-primary w-100 mt-2">Add to Cart</button>

</div>
</div>
</div>


<!-- TV -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/tv.jpg" class="product-img">
<div class="card-body">

<span class="badge bg-danger mb-2">TV</span>

<h6>Samsung 55" Smart TV</h6>

<span class="price">₹54999</span>
<span class="oldprice">₹69999</span>

<p class="discount">21% Off</p>

<span class="rating">4.6 ★</span>

<button class="btn btn-primary w-100 mt-2">Add to Cart</button>

</div>
</div>
</div>


<!-- Tablet -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/tablet.jpg" class="product-img">
<div class="card-body">

<span class="badge bg-secondary mb-2">Tablet</span>

<h6>Apple iPad Air</h6>

<span class="price">₹49999</span>
<span class="oldprice">₹59999</span>

<p class="discount">17% Off</p>

<span class="rating">4.7 ★</span>

<button class="btn btn-primary w-100 mt-2">Add to Cart</button>

</div>
</div>
</div>


<!-- Earphone -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/earphone.jpg" class="product-img">
<div class="card-body">

<span class="badge bg-dark mb-2">Earphone</span>

<h6>Boat Rockerz 255</h6>

<span class="price">₹999</span>
<span class="oldprice">₹2999</span>

<p class="discount">67% Off</p>

<span class="rating">4.2 ★</span>

<button class="btn btn-primary w-100 mt-2">Add to Cart</button>

</div>
</div>
</div>


<!-- Fan -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/fan.jpg" class="product-img">
<div class="card-body">

<span class="badge bg-primary mb-2">Fan</span>

<h6>Crompton Ceiling Fan</h6>

<span class="price">₹2499</span>
<span class="oldprice">₹3499</span>

<p class="discount">29% Off</p>

<span class="rating">4.0 ★</span>

<button class="btn btn-primary w-100 mt-2">Add to Cart</button>

</div>
</div>
</div>


<!-- AC -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/ac.jpg" class="product-img">
<div class="card-body">

<span class="badge bg-success mb-2">AC</span>

<h6>LG 1.5 Ton Split AC</h6>

<span class="price">₹35999</span>
<span class="oldprice">₹45999</span>

<p class="discount">22% Off</p>

<span class="rating">4.3 ★</span>

<button class="btn btn-primary w-100 mt-2">Add to Cart</button>

</div>
</div>
</div>


<!-- Washing Machine -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/washingmachine.jpg" class="product-img">
<div class="card-body">

<span class="badge bg-warning text-dark mb-2">Washing Machine</span>

<h6>Samsung Front Load Washer</h6>

<span class="price">₹32999</span>
<span class="oldprice">₹39999</span>

<p class="discount">17% Off</p>

<span class="rating">4.4 ★</span>

<button class="btn btn-primary w-100 mt-2">Add to Cart</button>

</div>
</div>
</div>

</div>

</div>

</body>
</html>