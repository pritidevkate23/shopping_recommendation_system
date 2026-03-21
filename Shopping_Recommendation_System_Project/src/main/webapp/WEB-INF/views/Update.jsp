<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Category</title>

<!-- Bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
body {
	background: linear-gradient(135deg, #eef2f7, #d9e4f5);
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.main-card {
	margin-top: 140px;
}

.card {
	border: none;
	border-radius: 12px;
}

.card-header {
	background: linear-gradient(45deg, #198754, #2fbf71);
	color: white;
	font-size: 22px;
	font-weight: 600;
	padding: 18px;
	border-top-left-radius: 12px;
	border-top-right-radius: 12px;
}

.form-label {
	font-weight: 600;
}

.btn-success {
	font-weight: 600;
	letter-spacing: 0.5px;
}

.btn-secondary {
	font-weight: 600;
}
</style>

</head>
<body>

	<div class="container main-card">

		<div class="row justify-content-center">

			<div class="col-md-6">

				<div class="card shadow-lg">

					<div class="card-header text-center">
						<i class="fa-solid fa-pen-to-square"></i> Update Category
					</div>

					<div class="card-body p-4">

						<form action="finalupdate" method="post" onsubmit="return confirm('Are you sure you want to update this category?')">

							<!-- Hidden ID -->
							<input type="hidden" name="cid" value="${cid}">

							<div class="mb-3">
								<label class="form-label"> <i class="fa-solid fa-tag"></i>
									Category Name
								</label> <input type="text" name="cname" value="${cname}"
									class="form-control" required>
							</div>

							

							<div class="d-flex justify-content-between">

								<a href="viewc" class="btn btn-secondary"> <i
									class="fa-solid fa-arrow-left"></i> Back
								</a>

								<button type="submit" class="btn btn-success">
									<i class="fa-solid fa-pen"></i> Update Category
								</button>

							</div>

						</form>

						<br>

						<h5 class="text-center text-success">${msg}</h5>

					</div>

				</div>

			</div>

		</div>

	</div>

</body>
</html>