<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Account</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
body {
    background: linear-gradient(135deg, #667eea, #764ba2);
    min-height: 100vh;
}

.card {
    border-radius: 20px;
}

.form-control {
    border-radius: 10px;
}

.btn-custom {
    border-radius: 10px;
    background: #667eea;
    color: white;
}

.btn-custom:hover {
    background: #5a67d8;
}

.strength-bar {
    height: 5px;
    border-radius: 5px;
}
</style>

</head>

<body>

<div class="container d-flex justify-content-center align-items-center" style="min-height:100vh;">

    <div class="col-md-5">
        <div class="card shadow-lg p-4">

            <!-- Header -->
            <div class="text-center mb-3">
                <i class="fa fa-user-plus fa-3x text-primary"></i>
                <h3 class="mt-2">Create Account</h3>
                <p class="text-muted">Sign up to get started</p>
            </div>

            <!-- Form -->
            <form action="register" method="post" onsubmit="return validateForm()">

                <!-- Name -->
                <div class="mb-3">
                    <label>Full Name</label>
                    <input type="text" name="name" class="form-control" placeholder="Enter full name" required>
                </div>

                <!-- Email -->
                <div class="mb-3">
                    <label>Email Address</label>
                    <input type="email" id="email" name="email" class="form-control" placeholder="Enter email" onkeyup="checkEmail()" required>
                    <small id="emailMsg"></small>
                </div>

                <!-- Password -->
                <div class="mb-3">
                    <label>Password</label>
                    <div class="input-group">
                        <input type="password" id="password" name="password" class="form-control" placeholder="Enter password" onkeyup="checkStrength()" required>
                        <span class="input-group-text" onclick="togglePassword('password','icon1')" style="cursor:pointer;">
                            <i class="fa fa-eye" id="icon1"></i>
                        </span>
                    </div>

                    <!-- Strength Bar -->
                    <div class="progress mt-2">
                        <div id="strengthBar" class="progress-bar strength-bar"></div>
                    </div>
                </div>

                <!-- Confirm Password -->
                <div class="mb-3">
                    <label>Confirm Password</label>
                    <div class="input-group">
                        <input type="password" id="confirmPassword" class="form-control" placeholder="Confirm password" required>
                        <span class="input-group-text" onclick="togglePassword('confirmPassword','icon2')" style="cursor:pointer;">
                            <i class="fa fa-eye" id="icon2"></i>
                        </span>
                    </div>
                </div>

                <!-- Role -->
                <div class="mb-3">
                    <label>Select Role</label>
                    <select name="role" class="form-control">
                        <option value="ROLE_USER">User</option>
                        <option value="ROLE_ADMIN">Admin</option>
                    </select>
                </div>

                <!-- Button -->
                <button type="submit" class="btn btn-custom w-100">
                    <i class="fa fa-user-plus"></i> Create Account
                </button>

            </form>

            <!-- Footer -->
            <div class="text-center mt-3">
                <span>Already have an account?</span>
                <a href="login">Login</a>
            </div>

        </div>
    </div>

</div>

<!-- JS -->
<script>

// Toggle Password
function togglePassword(fieldId, iconId) {
    let field = document.getElementById(fieldId);
    let icon = document.getElementById(iconId);

    if (field.type === "password") {
        field.type = "text";
        icon.classList.replace("fa-eye","fa-eye-slash");
    } else {
        field.type = "password";
        icon.classList.replace("fa-eye-slash","fa-eye");
    }
}

// Password Strength
function checkStrength() {
    let pass = document.getElementById("password").value;
    let bar = document.getElementById("strengthBar");

    let strength = 0;

    if (pass.length > 5) strength += 25;
    if (pass.match(/[A-Z]/)) strength += 25;
    if (pass.match(/[0-9]/)) strength += 25;
    if (pass.match(/[@$!%*?&]/)) strength += 25;

    bar.style.width = strength + "%";

    if (strength <= 25) bar.className = "progress-bar bg-danger";
    else if (strength <= 50) bar.className = "progress-bar bg-warning";
    else if (strength <= 75) bar.className = "progress-bar bg-info";
    else bar.className = "progress-bar bg-success";
}

// Confirm Password Validation
function validateForm() {
    let p = document.getElementById("password").value;
    let c = document.getElementById("confirmPassword").value;

    if (p !== c) {
        alert("Passwords do not match!");
        return false;
    }
    return true;
}

// Email Check (AJAX)
function checkEmail() {
    let email = document.getElementById("email").value;

    fetch("checkEmail?email=" + email)
    .then(res => res.text())
    .then(data => {
        let msg = document.getElementById("emailMsg");

        if (data === "EXISTS") {
            msg.innerHTML = "Email already exists";
            msg.style.color = "red";
        } else {
            msg.innerHTML = "Email available";
            msg.style.color = "green";
        }
    });
}

</script>

</body>
</html>