<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>User Dashboard</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

<style>

body{
    margin:0;
    font-family:Arial;
    background:#f4f6f9;
}

/* Navbar */
.navbar{
    padding:12px;
}

/* Cards */
.dashboard-card{
    border:none;
    border-radius:10px;
    padding:20px;
    color:white;
    box-shadow:0 3px 8px rgba(0,0,0,0.1);
}

.orders{ background:#3b82f6; }
.cart{ background:#10b981; }
.wishlist{ background:#f59e0b; }
.profile{ background:#ef4444; }

/* Table */
.table-section{
    background:white;
    padding:20px;
    border-radius:10px;
    margin-top:20px;
    box-shadow:0 3px 8px rgba(0,0,0,0.08);
}

.sidebar-link{
    display:block;
    padding:10px;
    color:white;
    text-decoration:none;
    border-radius:6px;
}

.sidebar-link:hover{
    background:#334155;
}

.profile-icon{
    width:60px;
    height:60px;
    background: linear-gradient(135deg, #6366f1, #4f46e5);
    border-radius:50%;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:24px;
    margin:auto;
}

</style>

</head>
<body>

<!-- 🔹 NAVBAR -->
<nav class="navbar navbar-dark bg-dark fixed-top shadow-sm">
<div class="container-fluid">

<button class="navbar-toggler me-2" type="button"
data-bs-toggle="offcanvas" data-bs-target="#offcanvasMenu">
<span class="navbar-toggler-icon"></span>
</button>

<a class="navbar-brand fw-bold" href="#">User Dashboard</a>

<span class="text-white small">Welcome, User</span>

<!-- 🔹 SIDEBAR -->
<div class="offcanvas offcanvas-start text-bg-dark" id="offcanvasMenu">

<div class="offcanvas-header">
<h6 class="offcanvas-title">USER PANEL</h6>
<button type="button" class="btn-close btn-close-white"
data-bs-dismiss="offcanvas"></button>
</div>

<div class="offcanvas-body">

<!-- Profile -->
<a href="userProfile" class="text-decoration-none text-light">
<div class="text-center mb-4">
<div class="profile-icon">
<i class="fa fa-user"></i>
</div>
<div class="mt-2 small">My Profile</div>
</div>
</a>

<!-- MENU -->

<a class="sidebar-link" href="UserViewProducts">
<i class="fa fa-box"></i> Browse Products
</a>

<a class="sidebar-link" href="viewCart">
<i class="fa fa-shopping-cart"></i> My Cart
</a>

<a class="sidebar-link" href="wishlist">
<i class="fa fa-heart"></i> Wishlist
</a>

<a class="sidebar-link" href="myOrders">
<i class="fa fa-list"></i> My Orders
</a>

<a class="sidebar-link" href="trackOrder">
<i class="fa fa-truck"></i> Track Order
</a>

<hr class="text-secondary">

<a class="sidebar-link text-danger" href="logout">
<i class="fa fa-sign-out-alt"></i> Logout
</a>

</div>
</div>

</div>
</nav>


<!-- 🔹 DASHBOARD CONTENT -->

<div class="container mt-5 pt-4">

<div class="row g-3">

<div class="col-md-3">
<div class="dashboard-card orders">
<h5>Total Orders</h5>
<h2>5</h2>
</div>
</div>

<div class="col-md-3">
<div class="dashboard-card cart">
<h5>Cart Items</h5>
<h2>2</h2>
</div>
</div>

<div class="col-md-3">
<div class="dashboard-card wishlist">
<h5>Wishlist</h5>
<h2>4</h2>
</div>
</div>

<div class="col-md-3">
<div class="dashboard-card profile">
<h5>Profile</h5>
<h2>Active</h2>
</div>
</div>

</div>


<!-- 🔹 RECENT ORDERS -->

<div class="table-section">

<h4>My Recent Orders</h4>

<table class="table table-striped table-hover">

<thead class="table-dark">
<tr>
<th>Order ID</th>
<th>Product</th>
<th>Amount</th>
<th>Status</th>
</tr>
</thead>

<tbody>

<tr>
<td>201</td>
<td>Mobile</td>
<td>₹15,000</td>
<td><span class="badge bg-success">Delivered</span></td>
</tr>

<tr>
<td>202</td>
<td>Headphones</td>
<td>₹2,000</td>
<td><span class="badge bg-warning text-dark">Pending</span></td>
</tr>

<tr>
<td>203</td>
<td>Shoes</td>
<td>₹3,500</td>
<td><span class="badge bg-info">Shipped</span></td>
</tr>

</tbody>

</table>

</div>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>