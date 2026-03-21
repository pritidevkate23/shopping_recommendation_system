<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Shopping Recommendation System</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

/* ===== Body ===== */

body{
font-family: 'Segoe UI', sans-serif;
background: linear-gradient(120deg,#6a11cb,#2575fc);
height:100vh;
margin:0;
color:white;
overflow-x:hidden;
}

/* ===== Navbar ===== */

.navbar{
background: rgba(0,0,0,0.25);
backdrop-filter: blur(10px);
}

.navbar-brand{
font-weight:bold;
font-size:22px;
}

.navbar .btn{
border-radius:25px;
padding:8px 20px;
}

/* ===== Hero Section ===== */

.hero{
display:flex;
align-items:center;
justify-content:center;
height:85vh;
text-align:center;

/* ✅ Background Image from folder */
background: url('${pageContext.request.contextPath}/img/bg.jpg') no-repeat center center/cover;

/* Overlay setup */
position: relative;
z-index: 1;
}

/* ✅ Overlay */
.hero::before{
content:'';
position:absolute;
top:0;
left:0;
width:100%;
height:100%;
background: rgba(0,0,0,0.5);
z-index:-1;
}

/* Ensure text above overlay */
.hero > div{
position:relative;
z-index:2;
}

.hero h1{
font-size:55px;
font-weight:bold;
letter-spacing:1px;
}

.hero p{
font-size:20px;
margin-top:15px;
opacity:0.9;
}

.btn-start{
margin-top:35px;
padding:14px 40px;
font-size:20px;
border-radius:40px;
background:white;
color:#2575fc;
font-weight:bold;
transition:0.3s;
box-shadow:0 5px 20px rgba(0,0,0,0.3);
}

.btn-start:hover{
background:#ffd700;
color:black;
transform:scale(1.07);
}

/* ===== Feature Section ===== */

.features{
background:white;
color:black;
padding:70px 0;
}

.feature-box{
text-align:center;
padding:30px;
border-radius:15px;
transition:0.3s;
}

.feature-box i{
font-size:40px;
color:#2575fc;
margin-bottom:15px;
}

.feature-box:hover{
transform:translateY(-8px);
box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

/* ===== Footer ===== */

.footer{
background:#111;
color:white;
text-align:center;
padding:18px;
font-size:14px;
}

/* ===== Responsive ===== */

@media(max-width:768px){

.hero h1{
font-size:38px;
}

.hero p{
font-size:18px;
}

}

</style>

</head>

<body>

<!-- ===== Navbar ===== -->

<nav class="navbar navbar-expand-lg navbar-dark">

<div class="container">

<a class="navbar-brand" href="design">
<i class="fa-solid fa-cart-shopping"></i>
Smart Shopping
</a>

<div>

<a href="login" class="btn btn-light me-2">
<i class="fa-solid fa-right-to-bracket"></i> Login
</a>

<a href="register" class="btn btn-warning">
<i class="fa-solid fa-user-plus"></i> Register
</a>

</div>

</div>

</nav>


<!-- ===== Hero Section ===== -->

<div class="hero">

<div>

<h1>Smart Shopping Recommendation System</h1>

<p>
Discover products you love with intelligent AI powered recommendations
based on your shopping behavior.
</p>

<a href="design" class="btn btn-start">
Get Started
</a>

</div>

</div>


<!-- ===== Features ===== -->

<div class="features">

<div class="container">

<div class="row text-center mb-4">
<h2>System Features</h2>
</div>

<div class="row">

<div class="col-md-4">
<div class="feature-box">

<i class="fa-solid fa-brain"></i>

<h4>Smart Recommendations</h4>

<p>
Get personalized product suggestions using Apriori algorithm
and machine learning techniques.
</p>

</div>
</div>


<div class="col-md-4">
<div class="feature-box">

<i class="fa-solid fa-cart-plus"></i>

<h4>Easy Shopping</h4>

<p>
Browse products, add to cart and purchase easily
with a user friendly dashboard.
</p>

</div>
</div>


<div class="col-md-4">
<div class="feature-box">

<i class="fa-solid fa-shield-halved"></i>

<h4>Secure System</h4>

<p>
Secure login, encrypted passwords and safe transactions
for all users.
</p>

</div>
</div>

</div>

</div>

</div>


<!-- ===== Footer ===== -->

<div class="footer">

<p>
© 2026 Smart Shopping Recommendation System
| Developed by <b>Priti Devkate</b>
</p>

</div>

</body>
</html>