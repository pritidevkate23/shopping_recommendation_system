<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Orders</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
body {
    background: #f5f6fa;
}

/* Navbar */
.navbar {
    box-shadow: 0 3px 10px rgba(0,0,0,0.1);
}

/* Page header */
.page-header {
    margin: 30px 0 20px 0;
    text-align: center;
}

/* Table card */
.table-card {
    background: #ffffff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.08);
}

/* Table styling */
.table th {
    background-color: #0d6efd;
    color: #fff;
    text-align: center;
}

.table td {
    text-align: center;
    vertical-align: middle;
}

.btn-sm {
    padding: 5px 10px;
}

/* Footer */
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

<!-- 🔷 Page Header -->
<div class="container">
    <div class="page-header">
        <h3 class="fw-bold"><i class="fa-solid fa-boxes-packing text-primary"></i> My Orders</h3>
        <p class="text-muted">View and manage your orders</p>
    </div>

    <!-- 🔷 Table Card -->
    <div class="table-card">
        <table class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>City</th>
                    <th>Payment</th>
                    <th>Total</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="o" items="${orders}">
                    <tr>
                        <td>${o.orderId}</td>
                        <td>${o.name}</td>
                        <td>${o.city}</td>
                        <td>${o.payment}</td>
                        <td>₹ ${o.total}</td>
                        <td>
                            <a href="deleteOrder?orderId=${o.orderId}" 
                               class="btn btn-danger btn-sm" 
                               onclick="return confirm('Are you sure you want to delete this order?');">
                                <i class="fa-solid fa-trash"></i> Delete
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty orders}">
                    <tr>
                        <td colspan="6" class="text-center text-muted">No orders found</td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>

<!-- 🔷 Footer -->
<div class="footer">
    © 2026 pkSmartMarket | Secure Shopping Experience
</div>

</body>
</html>