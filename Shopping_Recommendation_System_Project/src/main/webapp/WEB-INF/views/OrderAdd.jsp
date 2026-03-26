<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Order</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
body{
    background: linear-gradient(135deg, #e3f2fd, #f8f9fa);
}

/* Navbar */
.navbar{
    box-shadow:0 3px 10px rgba(0,0,0,0.1);
}

/* Card */
.order-card{
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 8px 20px rgba(0,0,0,0.1);
    max-width:600px;
    width:100%;
}

/* Center layout */
.wrapper{
    margin-top:60px;
    margin-bottom:60px;
    display:flex;
    justify-content:center;
}

/* Button */
.btn-success{
    padding:12px;
    font-size:16px;
    border-radius:8px;
}

/* Input focus */
.form-control:focus{
    border-color:#0d6efd;
    box-shadow:0 0 5px rgba(13,110,253,0.3);
}

/* Footer */
.footer{
    padding:15px;
    text-align:center;
    background:#212529;
    color:white;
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
        <a href="${pageContext.request.contextPath}/viewProducts" class="btn btn-outline-light btn-sm me-2">
            <i class="fa-solid fa-store"></i> Products
        </a>

        <a href="${pageContext.request.contextPath}/viewCart" class="btn btn-outline-light btn-sm">
            <i class="fa-solid fa-cart-shopping"></i> Cart
        </a>
    </div>
</nav>

<!-- 🔷 MAIN CONTENT -->
<div class="container wrapper">

    <div class="order-card">

        <h4 class="text-center mb-4 fw-bold">
            <i class="fa-solid fa-box text-primary"></i> Place Your Order
        </h4>

        <form action="${pageContext.request.contextPath}/placeOrder" method="post">

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="fw-bold">Full Name</label>
                    <input type="text" name="name" class="form-control" placeholder="Enter full name" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label class="fw-bold">Mobile</label>
                    <input type="text" name="mobile" class="form-control"
                           pattern="[0-9]{10}" placeholder="10-digit number" required>
                </div>
            </div>

            <div class="mb-3">
                <label class="fw-bold">Address</label>
                <textarea name="address" class="form-control" rows="3"
                          placeholder="Enter full address" required></textarea>
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="fw-bold">City</label>
                    <input type="text" name="city" class="form-control" placeholder="City" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label class="fw-bold">Pincode</label>
                    <input type="text" name="pincode" class="form-control"
                           pattern="[0-9]{6}" placeholder="6-digit pincode" required>
                </div>
            </div>

            <div class="mb-4">
                <label class="fw-bold">Payment Mode</label>
                <select name="payment" class="form-select">
                    <option value="COD">Cash on Delivery</option>
                    <option value="ONLINE">Online Payment</option>
                </select>
            </div>

            <button type="submit" class="btn btn-success w-100">
                <i class="fa-solid fa-credit-card"></i> Place Order
            </button>

        </form>

    </div>

</div>

<!-- 🔷 FOOTER -->
<div class="footer">
    © 2026 pkSmartMarket | Secure Shopping Experience
</div>

</body>
</html>