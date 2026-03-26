<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <title>My Cart</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

    <style>
        body{
            background:#f4f6f9;
        }

        .cart-container{
            background:white;
            padding:25px;
            border-radius:12px;
            box-shadow:0 4px 12px rgba(0,0,0,0.08);
        }

        .table th{
            text-align:center;
        }

        .table td{
            vertical-align:middle;
            text-align:center;
        }

        .total-box{
            font-size:18px;
            font-weight:bold;
            text-align:right;
        }

        .empty-cart{
            text-align:center;
            padding:50px;
            color:#6c757d;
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

<div class="container mt-5">

    <div class="cart-container">

        <!-- HEADER -->
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h3><i class="fa fa-shopping-cart"></i> My Cart</h3>

            <a href="UserViewProducts" class="btn btn-primary">
                <i class="fa fa-arrow-left"></i> Continue Shopping
            </a>
        </div>

        <!-- EMPTY CART -->
        <c:if test="${empty cartList}">
            <div class="empty-cart">
                <i class="fa fa-cart-shopping fa-3x mb-3"></i>
                <h5>Your cart is empty</h5>
                <p>Add products to your cart</p>
            </div>
        </c:if>

        <!-- CART TABLE -->
        <c:if test="${not empty cartList}">

            <table class="table table-bordered table-hover">

                <thead class="table-dark">
                    <tr>
                        <th>#</th>
                        <th>Product</th>
                        <th>Price (₹)</th>
                        <th>Quantity</th>
                        <th>Subtotal (₹)</th>
                    </tr>
                </thead>

                <tbody>

                    <c:set var="total" value="0"/>

                    <c:forEach var="c" items="${cartList}" varStatus="status">

                        <c:set var="subtotal" value="${c.price * c.quantity}"/>
                        <c:set var="total" value="${total + subtotal}"/>

                        <tr>
                            <td>${status.count}</td>
                            <td>${c.pname}</td>
                            <td>${c.price}</td>
                            <td>${c.quantity}</td>
                            <td>${subtotal}</td>
                        </tr>

                    </c:forEach>

                </tbody>

            </table>

            <!-- TOTAL -->
            <div class="total-box mt-3">
                Total Amount: ₹ ${total}
            </div>

            <!-- CHECKOUT BUTTON -->
            <a href="${pageContext.request.contextPath}/addOrder"
   class="btn btn-success">
   Proceed to Checkout
</a>

        </c:if>

    </div>

</div>

<div class="footer">
    © 2026 pkSmartMarket | Secure Shopping Experience
</div>
</body>
</html>