<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>pkSmartMarket</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body
{
background:#f1f3f6;font-family:Arial;
}
.navbar
{
background:#2874f0;
}
.navbar-brand
{
	color:white;
	font-size:22px;
	font-weight:bold;
}
.nav-link
{
	color:white !important;
	margin-left:15px;

}
.card
{
	border:none;
	border-radius:10px;
	transition:0.3s;
	overflow:hidden;
	}
.card:hover
{
	transform:translateY(-6px);
	box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

.product-img
{
	height:180px;
	object-fit:contain;
	padding:10px;
	background:white;
	}
.price
{
font-size:18px;
font-weight:bold;
color:#388e3c;
}
.oldprice
{
text-decoration:line-through;
color:gray;
font-size:14px;
margin-left:5px;
}
.discount
{
color:#388e3c;
font-size:14px;
font-weight:600;
}

.rating
{
background:#388e3c;
color:white;
padding:2px 6px;
border-radius:4px;
font-size:13px;
}
</style>

</head>

<body>

<nav class="navbar navbar-expand-lg">
<div class="container">
<a class="navbar-brand">ShopNow</a>
<input class="form-control w-50" type="search" placeholder="Search bags">
<ul class="navbar-nav">
<li class="nav-item"><a class="nav-link btn btn-light text-dark px-3">Login</a></li>
<li class="nav-item"><a class="nav-link">🛒 Cart</a></li>
</ul>
</div>
</nav>

<div class="container mt-4">
<h3 class="mb-4">Trending Bags</h3>

<div class="row g-4">

<!-- Backpack -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/bag1.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-primary mb-2">Backpack</span>
<h6>Wildcraft Backpack</h6>
<span class="price">₹1499</span>
<span class="oldprice">₹1999</span>
<p class="discount">25% Off</p>
<span class="rating">4.5 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Handbag -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/bag2.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-success mb-2">Handbag</span>
<h6>Women Stylish Handbag</h6>
<span class="price">₹1999</span>
<span class="oldprice">₹2599</span>
<p class="discount">23% Off</p>
<span class="rating">4.4 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Travel Bag -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/bag3.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-warning text-dark mb-2">Travel</span>
<h6>Large Travel Duffel Bag</h6>
<span class="price">₹2499</span>
<span class="oldprice">₹3499</span>
<p class="discount">29% Off</p>
<span class="rating">4.6 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Laptop Bag -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/laptop_bag.jpeg" class="product-img">
<div class="card-body">
<span class="badge bg-info mb-2">Laptop</span>
<h6>Office Laptop Bag</h6>
<span class="price">₹1299</span>
<span class="oldprice">₹1799</span>
<p class="discount">28% Off</p>
<span class="rating">4.3 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Sling Bag -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/bag4.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-danger mb-2">Sling</span>
<h6>Trendy Sling Bag</h6>
<span class="price">₹899</span>
<span class="oldprice">₹1299</span>
<p class="discount">31% Off</p>
<span class="rating">4.2 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- School Bag -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="images/Schoolbag.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-secondary mb-2">School</span>
<h6>Kids School Bag</h6>
<span class="price">₹799</span>
<span class="oldprice">₹1199</span>
<p class="discount">33% Off</p>
<span class="rating">4.3 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

</div>
</div>

</body>
</html>