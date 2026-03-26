<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>pkSmartMarket</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{background:#f1f3f6;font-family:Arial;}
.navbar{background:#2874f0;}
.navbar-brand{color:white;font-size:22px;font-weight:bold;}
.nav-link{color:white !important;margin-left:15px;}
.card{border:none;border-radius:10px;transition:0.3s;overflow:hidden;}
.card:hover{transform:translateY(-6px);box-shadow:0 10px 25px rgba(0,0,0,0.2);}
.product-img{height:180px;object-fit:contain;padding:10px;background:white;}
.price{font-size:18px;font-weight:bold;color:#388e3c;}
.oldprice{text-decoration:line-through;color:gray;font-size:14px;margin-left:5px;}
.discount{color:#388e3c;font-size:14px;font-weight:600;}
.rating{background:#388e3c;color:white;padding:2px 6px;border-radius:4px;font-size:13px;}
</style>

</head>

<body>

<nav class="navbar navbar-expand-lg">
<div class="container">
<a class="navbar-brand">ShopNow Store</a>
<input class="form-control w-50" type="search" placeholder="Search beauty products">
<ul class="navbar-nav">
<li class="nav-item"><a class="nav-link btn btn-light text-dark px-3">Login</a></li>
<li class="nav-item"><a class="nav-link">🛒 Cart</a></li>
</ul>
</div>
</nav>

<div class="container mt-4">
<h3 class="mb-4">Trending Beauty Products</h3>

<div class="row g-4">

<!-- Face Cream -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/cream.jpeg" class="product-img">
<div class="card-body">
<span class="badge bg-primary mb-2">Skin Care</span>
<h6>Vitamin C Face Cream</h6>
<span class="price">₹499</span>
<span class="oldprice">₹799</span>
<p class="discount">38% Off</p>
<span class="rating">4.4 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Lipstick -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/lipstick.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-danger mb-2">Makeup</span>
<h6>Matte Lipstick</h6>
<span class="price">₹299</span>
<span class="oldprice">₹499</span>
<p class="discount">40% Off</p>
<span class="rating">4.5 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Perfume -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/perfume.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-success mb-2">Fragrance</span>
<h6>Luxury Perfume</h6>
<span class="price">₹999</span>
<span class="oldprice">₹1499</span>
<p class="discount">33% Off</p>
<span class="rating">4.6 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Face Wash -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/facewash.jpeg" class="product-img">
<div class="card-body">
<span class="badge bg-primary mb-2">Skin Care</span>
<h6>Foaming Face Wash</h6>
<span class="price">₹249</span>
<span class="oldprice">₹399</span>
<p class="discount">38% Off</p>
<span class="rating">4.3 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Sunscreen -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/sunscreen.png" class="product-img">
<div class="card-body">
<span class="badge bg-warning text-dark mb-2">Skin Care</span>
<h6>SPF 50 Sunscreen</h6>
<span class="price">₹399</span>
<span class="oldprice">₹599</span>
<p class="discount">33% Off</p>
<span class="rating">4.5 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Kajal -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/kajal.jpeg" class="product-img">
<div class="card-body">
<span class="badge bg-dark mb-2">Makeup</span>
<h6>Waterproof Kajal</h6>
<span class="price">₹199</span>
<span class="oldprice">₹299</span>
<p class="discount">33% Off</p>
<span class="rating">4.6 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Hair Oil -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/hair.png" class="product-img">
<div class="card-body">
<span class="badge bg-success mb-2">Hair Care</span>
<h6>Herbal Hair Oil</h6>
<span class="price">₹299</span>
<span class="oldprice">₹499</span>
<p class="discount">40% Off</p>
<span class="rating">4.3 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Nail Polish -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/nail.png" class="product-img">
<div class="card-body">
<span class="badge bg-danger mb-2">Makeup</span>
<h6>Glossy Nail Polish</h6>
<span class="price">₹149</span>
<span class="oldprice">₹249</span>
<p class="discount">40% Off</p>
<span class="rating">4.2 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>
<!-- Face Serum -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/per.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-primary mb-2">Skin Care</span>
<h6>Vitamin C Face Serum</h6>
<span class="price">₹599</span>
<span class="oldprice">₹899</span>
<p class="discount">33% Off</p>
<span class="rating">4.6 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

</div>
</div>

</body>
</html>