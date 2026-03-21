<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Checkout</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    background:#f4f6f9;
}

.box{
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 4px 10px rgba(0,0,0,0.08);
}
</style>

</head>
<body>

<div class="container mt-4">

    <h3 class="mb-4">💳 Checkout</h3>

    <div class="row">

        <!-- ADDRESS FORM -->
        <div class="col-md-7">
            <div class="box">

                <h5>Shipping Address</h5>
                <hr>

                <form action="placeOrder" method="post">

                    <div class="mb-3">
                        <label>Name</label>
                        <input type="text" name="name" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label>Mobile</label>
                        <input type="text" name="mobile" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label>Address</label>
                        <textarea name="address" class="form-control" required></textarea>
                    </div>

                    <div class="mb-3">
                        <label>City</label>
                        <input type="text" name="city" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label>Pincode</label>
                        <input type="text" name="pincode" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label>Payment Mode</label>
                        <select name="payment" class="form-control">
                            <option value="COD">Cash on Delivery</option>
                            <option value="ONLINE">Online Payment</option>
                        </select>
                    </div>

                    <button type="submit" class="btn btn-success w-100">
                        Place Order
                    </button>

                </form>

            </div>
        </div>

        <!-- ORDER SUMMARY -->
        <div class="col-md-5">

            <div class="box">

                <h5>Order Summary</h5>
                <hr>

                <c:forEach var="c" items="${cartList}">
                    <p>${c.pname} (x${c.qty}) - ₹ ${c.price * c.qty}</p>
                </c:forEach>

                <hr>

                <h4>Total: ₹ ${totalAmount}</h4>

            </div>

        </div>

    </div>

</div>

</body>
</html>