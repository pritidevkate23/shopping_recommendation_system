<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>

<!-- Bootstrap CSS -->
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

/* Dashboard Cards */

.dashboard-card{
    border:none;
    border-radius:10px;
    padding:20px;
    color:white;
    box-shadow:0 3px 8px rgba(0,0,0,0.1);
}

.users{ background:#3b82f6; }
.orders{ background:#10b981; }
.revenue{ background:#f59e0b; }
.products{ background:#ef4444; }

/* Table Section */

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
    background:#475569;
    border-radius:50%;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:24px;
    margin:auto;
    background: linear-gradient(135deg, #1abc9c, #16a085);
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

<a class="navbar-brand fw-bold" href="#">Admin Dashboard</a>

<span class="text-white small">Welcome, Admin</span>

<!-- 🔹 SIDEBAR -->
<div class="offcanvas offcanvas-start text-bg-dark"
id="offcanvasMenu">

<div class="offcanvas-header">
<h6 class="offcanvas-title fw-semibold">ADMIN PANEL</h6>
<button type="button" class="btn-close btn-close-white"
data-bs-dismiss="offcanvas"></button>
</div>

<div class="offcanvas-body">

<!-- Profile -->

<a href="viewprofile" class="text-decoration-none text-light">
<div class="text-center mb-4">
<div class="profile-icon">
<i class="fa fa-user"></i>
</div>
<div class="mt-2 small">Administrator</div>
</div>
</a>

<!-- MENU -->

<!-- Category Management -->

<a class="sidebar-link" data-bs-toggle="collapse" href="#categoryMenu">
<i class="fa fa-layer-group"></i> Category Management
<i class="fa fa-angle-down float-end"></i>
</a>

<div class="collapse ps-3" id="categoryMenu">

<a class="sidebar-link" href="newCategory">
<i class="fa fa-plus-circle"></i> Add Category
</a>

<a class="sidebar-link" href="viewc">
<i class="fa fa-list"></i> View Category
</a>

</div>


<!-- Product Management -->

<a class="sidebar-link" data-bs-toggle="collapse" href="#productMenu">
<i class="fa fa-box"></i> Product Management
<i class="fa fa-angle-down float-end"></i>
</a>

<div class="collapse ps-3" id="productMenu">

<a class="sidebar-link" href="AddProduct">
<i class="fa fa-plus-circle"></i> Add Product
</a>

<a class="sidebar-link" href="viewProduct">
<i class="fa fa-list"></i> View Product
</a>

</div>


<!-- Order Management -->

<a class="sidebar-link" data-bs-toggle="collapse" href="#orderMenu">
<i class="fa fa-shopping-cart"></i> Order Management
<i class="fa fa-angle-down float-end"></i>
</a>

<div class="collapse ps-3" id="orderMenu">

<a class="sidebar-link" href="viewOrders">
<i class="fa fa-list"></i> View Orders
</a>

<a class="sidebar-link" href="orderStatus">
<i class="fa fa-truck"></i> Order Status
</a>

</div>


<!-- Transaction Management -->

<a class="sidebar-link" data-bs-toggle="collapse" href="#transactionMenu">
<i class="fa fa-credit-card"></i> Transaction Management
<i class="fa fa-angle-down float-end"></i>
</a>

<div class="collapse ps-3" id="transactionMenu">

<a class="sidebar-link" href="viewTransactions">
<i class="fa fa-list"></i> View Transactions
</a>

</div>


<!-- Transaction History -->

<a class="sidebar-link" href="history">
<i class="fa fa-clock-rotate-left"></i> Transaction History
</a>


<hr class="text-secondary">


<!-- Logout -->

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
<div class="dashboard-card users">
<h5>Total Users</h5>
<h2>0</h2>
</div>
</div>

<div class="col-md-3">
<div class="dashboard-card orders">
<h5>Total Orders</h5>
<h2>000</h2>
</div>
</div>

<div class="col-md-3">
<div class="dashboard-card revenue">
<h5>Total Revenue</h5>
<h2>₹00,000</h2>
</div>
</div>

<div class="col-md-3">
<div class="dashboard-card products">
<h5>Total Products</h5>
<h2>20</h2>
</div>
</div>

</div>


<!-- 🔹 Recent Orders Table 

<div class="table-section">

<h4>Recent Orders</h4>

<table class="table table-striped table-hover">

<thead class="table-dark">
<tr>
<th>Order ID</th>
<th>Customer</th>
<th>Product</th>
<th>Status</th>
</tr>
</thead>

<tbody>

<tr>
<td>101</td>
<td>Shreyas</td>
<td>Laptop</td>
<td><span class="badge bg-success">Delivered</span></td>
</tr>

<tr>
<td>102</td>
<td>Prachi</td>
<td>Mobile</td>
<td><span class="badge bg-warning text-dark">Pending</span></td>
</tr>

<tr>
<td>103</td>
<td>Anushri</td>
<td>Headphones</td>
<td><span class="badge bg-info">Shipped</span></td>
</tr>

</tbody>

</table>

</div>

</div>
-->

<!-- Bootstrap JS -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>