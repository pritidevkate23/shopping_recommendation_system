<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
body {
    background: linear-gradient(to right, #4facfe, #00f2fe);
    height: 100vh;
}

.card {
    border-radius: 15px;
}

.form-control {
    border-radius: 10px;
}

.btn-custom {
    border-radius: 10px;
    background-color: #4facfe;
    color: white;
}

.btn-custom:hover {
    background-color: #007bff;
}
</style>

</head>

<body>

<div class="container d-flex justify-content-center align-items-center" style="height:100vh;">

    <div class="col-md-4">
        <div class="card shadow-lg p-4">

            <div class="text-center mb-3">
                <i class="fa fa-user-circle fa-3x text-primary"></i>
                <h3 class="mt-2">Login</h3>
            </div>

            <!-- Error Message -->
            <c:if test="${param.error}">
                <div class="alert alert-danger text-center">
                    Invalid Email or Password
                </div>
            </c:if>

            <!-- Logout Message -->
            <c:if test="${param.logout}">
                <div class="alert alert-success text-center">
                    Logout Successfully
                </div>
            </c:if>

            <form action="dologin" method="post">
           
                <div class="mb-3">
                    <label>Email</label>
                    <input type="text" name="username" class="form-control" placeholder="Enter Email" required>
                </div>

                <div class="mb-3">
                    <label>Password</label>
                    <input type="password" name="password" class="form-control" placeholder="Enter Password" required>
                </div>

                <button type="submit" class="btn btn-custom w-100">
                    <i class="fa fa-sign-in-alt"></i> Login
                </button>

            </form>

            <div class="text-center mt-3">
                <a href="register">Create Account</a> |
                <a href="forgot-password">Forgot Password?</a>
            </div>

        </div>
    </div>

</div>

</body>
</html>