<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ShopNow Store</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
background:#f1f3f6;
font-family:Arial;
}

/* Navbar */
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

/* Cards */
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
<a class="navbar-brand">ShopNow Store</a>
<input class="form-control w-50" type="search" placeholder="Search books">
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

<!-- Books Section -->
<div class="container mt-4">
<h3 class="mb-4">Trending Books</h3>

<div class="row g-4">

<!-- Book 1 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/the_alchemist.jpeg" class="product-img">
<div class="card-body">
<span class="badge bg-primary mb-2">Fiction</span>
<h6>The Alchemist</h6>
<span class="price">₹299</span>
<span class="oldprice">₹399</span>
<p class="discount">25% Off</p>
<span class="rating">4.7 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Book 2 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/atomichabit.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-success mb-2">Self Help</span>
<h6>Atomic Habits</h6>
<span class="price">₹499</span>
<span class="oldprice">₹599</span>
<p class="discount">17% Off</p>
<span class="rating">4.8 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Book 3 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/think.png" class="product-img">
<div class="card-body">
<span class="badge bg-warning text-dark mb-2">Motivation</span>
<h6>Think and Grow Rich</h6>
<span class="price">₹199</span>
<span class="oldprice">₹299</span>
<p class="discount">33% Off</p>
<span class="rating">4.5 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Book 4 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/rich-dad-book-version.png" class="product-img">
<div class="card-body">
<span class="badge bg-info mb-2">Business</span>
<h6>Rich Dad Poor Dad</h6>
<span class="price">₹349</span>
<span class="oldprice">₹499</span>
<p class="discount">30% Off</p>
<span class="rating">4.6 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Book 5 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/harry_potter.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-danger mb-2">Novel</span>
<h6>Harry Potter</h6>
<span class="price">₹599</span>
<span class="oldprice">₹799</span>
<p class="discount">25% Off</p>
<span class="rating">4.9 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Book 6 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/java.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-secondary mb-2">Education</span>
<h6>Java Programming</h6>
<span class="price">₹699</span>
<span class="oldprice">₹899</span>
<p class="discount">22% Off</p>
<span class="rating">4.4 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>



<!-- Book 4 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/ikigai.jpeg" class="product-img">
<div class="card-body">
<span class="badge bg-info mb-2">Health and life</span>
<h6>Ikigai</h6>
<span class="price">₹89</span>
<span class="oldprice">₹99</span>
<p class="discount">10% Off</p>
<span class="rating">4.5 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>

<!-- Book 1 -->
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="card">
<img src="${pageContext.request.contextPath}/images/c++.jpg" class="product-img">
<div class="card-body">
<span class="badge bg-primary mb-2">Education</span>
<h6>C++ Programming</h6>
<span class="price">₹899</span>
<span class="oldprice">₹999</span>
<p class="discount">25% Off</p>
<span class="rating">4.7 ★</span>
<button class="btn btn-primary w-100 mt-2">Add to Cart</button>
</div>
</div>
</div>



</div>
</div>
</body>
</html>