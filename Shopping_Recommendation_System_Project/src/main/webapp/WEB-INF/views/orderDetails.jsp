<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Details</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
body {
    background: #f4f6f9;
}

.navbar {
    box-shadow: 0 3px 10px rgba(0,0,0,0.1);
}

.card-box {
    background: #fff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.08);
}

.table th {
    background-color: #0d6efd;
    color: white;
    text-align: center;
}

.table td {
    text-align: center;
}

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

<!-- 🔷 NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">
    <a class="navbar-brand fw-bold" href="#">
        <i class="fa-solid fa-cart-shopping"></i> pkSmartMarket
    </a>

    <div class="ms-auto">
        <a href="${pageContext.request.contextPath}/myOrders" class="btn btn-outline-light btn-sm">
            <i class="fa fa-arrow-left"></i> Back
        </a>
    </div>
</nav>

<div class="container mt-4">

    <h3 class="text-center mb-4 fw-bold">
        <i class="fa-solid fa-box text-primary"></i> Order Details
    </h3>

    <div class="card-box">

        <table class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>Item ID</th>
                    <th>Product ID</th>
                    <th>Quantity</th>
                    <th>Price</th>
                    <th>Total</th>
                </tr>
            </thead>

            <tbody>

                <c:set var="grandTotal" value="0"/>

                <c:forEach var="item" items="${items}">
                    <tr>
                        <td>${item.id}</td>
                        <td>${item.pid}</td>
                        <td>${item.quantity}</td>
                        <td>₹ ${item.price}</td>
                        <td>₹ ${item.quantity * item.price}</td>
                    </tr>

                    <!-- Calculate Total -->
                    <c:set var="grandTotal" value="${grandTotal + (item.quantity * item.price)}"/>
                </c:forEach>

                <c:if test="${empty items}">
                    <tr>
                        <td colspan="5" class="text-center text-muted">
                            No items found for this order
                        </td>
                    </tr>
                </c:if>

            </tbody>

            <!-- 🔥 GRAND TOTAL -->
            <tfoot>
                <tr>
                    <th colspan="4" class="text-end">Grand Total</th>
                    <th class="text-success">₹ ${grandTotal}</th>
                </tr>
            </tfoot>

        </table>

    </div>
</div>

<!-- 🔷 FOOTER -->
<div class="footer">
    © 2026 pkSmartMarket | Order Details Page
</div>

</body>
</html>