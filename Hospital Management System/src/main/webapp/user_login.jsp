<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>User Login</title>
<%@include file="component/all_css.jsp"%>
<style type="text/css">
.login-card {
	border-radius: 15px;
	border: none;
	overflow: hidden;
}

.login-header {
	background-color: var(--primary-color);
	color: white;
	padding: 30px;
	text-align: center;
}

.form-control:focus {
	box-shadow: 0 0 0 0.25rem rgba(13, 110, 253, 0.15);
	border-color: var(--primary-color);
}
</style>
</head>
<body class="bg-light">
	<%@include file="component/navbar.jsp"%>

	<div class="container py-5">
		<div class="row">
			<div class="col-md-5 mx-auto">
				<div class="card paint-card login-card shadow">
					<div class="login-header">
						<i class="fas fa-user-circle fa-4x mb-3"></i>
						<h3 class="fw-bold">User Login</h3>
						<p class="mb-0 text-white-50">Welcome back! Please login to your account.</p>
					</div>
					<div class="card-body p-4 p-md-5">
						<c:if test="${not empty errorMsg}">
							<div class="alert alert-danger alert-dismissible fade show" role="alert">
								<i class="fas fa-exclamation-circle me-2"></i> ${errorMsg}
								<button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
							</div>
							<c:remove var="errorMsg" scope="session" />
						</c:if>
						<c:if test="${not empty succMsg}">
							<div class="alert alert-success alert-dismissible fade show" role="alert">
								<i class="fas fa-check-circle me-2"></i> ${succMsg}
								<button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
							</div>
							<c:remove var="succMsg" scope="session" />
						</c:if>

						<form action="user_login" method="post">
							<div class="mb-4">
								<label class="form-label fw-bold">Email address</label>
								<div class="input-group">
									<span class="input-group-text bg-light border-end-0"><i class="fas fa-envelope text-muted"></i></span>
									<input required name="email" type="email" class="form-control bg-light border-start-0" placeholder="Enter your email">
								</div>
							</div>
							<div class="mb-4">
								<label class="form-label fw-bold">Password</label>
								<div class="input-group">
									<span class="input-group-text bg-light border-end-0"><i class="fas fa-lock text-muted"></i></span>
									<input required name="password" type="password" class="form-control bg-light border-start-0" placeholder="Enter your password">
								</div>
							</div>
							<div class="mb-4 d-grid">
								<button type="submit" class="btn btn-primary btn-lg shadow-sm">Login</button>
							</div>
						</form>
						<div class="text-center mt-4">
							<p class="mb-0 text-muted">Don't have an account? <a href="signup.jsp" class="text-decoration-none fw-bold">Create One</a></p>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>

</body>
</html>
