<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Transactions</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body { background-color: #f5f7fa; }
        .container { margin-top: 40px; }
        .card {
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        h3 { text-align: center; margin-bottom: 20px; }
        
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
        <a href="${pageContext.request.contextPath}/viewProducts" class="btn btn-outline-light btn-sm me-2">
            <i class="fa-solid fa-store"></i> Products
        </a>

        <a href="${pageContext.request.contextPath}/viewCart" class="btn btn-outline-light btn-sm">
            <i class="fa-solid fa-cart-shopping"></i> Cart
        </a>
    </div>
</nav>

<div class="container">
    <div class="card p-4">

        <h3>Transaction List</h3>

        <table class="table table-bordered table-hover text-center">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>User</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Amount</th>
                    <th>Type</th>
                    <th>Date</th>
                </tr>
            </thead>

            <tbody>
                <c:forEach var="t" items="${transactions}">
                    <tr>
                        <td>${t.tid}</td>
                        <td>${t.name}</td>
                        <td>${t.email}</td>
                        <td>${t.role}</td>
                        <td>₹ ${t.amount}</td>
                        <td>
                            <span class="badge 
                                ${t.type == 'credit' ? 'bg-success' : 'bg-danger'}">
                                ${t.type}
                            </span>
                        </td>
                        <td>${t.date}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

    </div>
</div>

<div class="footer">
    © 2026 pkSmartMarket | Secure Shopping Experience
</div>

</body>
</html>