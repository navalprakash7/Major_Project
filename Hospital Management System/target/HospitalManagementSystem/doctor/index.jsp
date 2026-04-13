<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Doctor Dashboard</title>

<%@include file="../component/all_css.jsp"%>

<style type="text/css">
.dashboard-card {
	border-radius: 15px;
	border: none;
	transition: all 0.3s ease;
}

.dashboard-card:hover {
	transform: translateY(-10px);
}

.icon-box {
	width: 80px;
	height: 80px;
	display: flex;
	align-items: center;
	justify-content: center;
	border-radius: 50%;
	margin: 0 auto 20px;
}

.bg-soft-primary { background-color: rgba(13, 110, 253, 0.1); color: #0d6efd; }
.bg-soft-success { background-color: rgba(25, 135, 84, 0.1); color: #198754; }
.bg-soft-warning { background-color: rgba(255, 193, 7, 0.1); color: #ffc107; }

.card-title {
	font-weight: 600;
	color: #495057;
}
</style>
</head>
<body class="bg-light">
	<%@include file="navbar.jsp"%>

	<c:if test="${empty doctObj}">
		<c:redirect url="../doctor_login.jsp"></c:redirect>
	</c:if>

	<div class="container py-5">
		<div class="d-flex align-items-center mb-5">
			<i class="fas fa-user-md fa-2x text-primary me-3"></i>
			<h2 class="fw-bold mb-0">Doctor Dashboard</h2>
		</div>

		<!-- Doctor Info -->
		<div class="row mb-5">
			<div class="col-md-6 mx-auto">
				<div class="card paint-card border-0 shadow-sm overflow-hidden" style="border-radius: 15px;">
					<div class="card-body p-0">
						<div class="row g-0">
							<div class="col-4 bg-primary d-flex align-items-center justify-content-center">
								<i class="fas fa-user-md fa-4x text-white"></i>
							</div>
							<div class="col-8 p-4">
								<h5 class="text-muted small text-uppercase mb-1">Welcome back,</h5>
								<h3 class="fw-bold mb-0">${doctObj.fullName}</h3>
								<p class="text-muted mb-0">${doctObj.specialist}</p>
								<div class="mt-3">
									<span class="badge bg-soft-success rounded-pill px-3 py-2">
										<i class="fas fa-circle me-1 small"></i> Online
									</span>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>

		<!-- Action Cards -->
		<div class="row g-4">
			<!-- View Patients Card -->
			<div class="col-md-6">
				<a href="patient.jsp" class="text-decoration-none">
					<div class="card paint-card dashboard-card h-100 shadow-sm border-0">
						<div class="card-body text-center p-5">
							<div class="icon-box bg-soft-primary">
								<i class="fas fa-procedures fa-2x"></i>
							</div>
							<h4 class="card-title mb-2">View Patients</h4>
							<p class="text-muted">Manage your patients and their medical records.</p>
							<div class="mt-4">
								<span class="btn btn-primary rounded-pill px-4">Access Records <i class="fas fa-arrow-right ms-2"></i></span>
							</div>
						</div>
					</div>
				</a>
			</div>

			<!-- View Appointments Card -->
			<div class="col-md-6">
				<a href="patient.jsp" class="text-decoration-none">
					<div class="card paint-card dashboard-card h-100 shadow-sm border-0">
						<div class="card-body text-center p-5">
							<div class="icon-box bg-soft-warning">
								<i class="fas fa-calendar-check fa-2x"></i>
							</div>
							<h4 class="card-title mb-2">My Appointments</h4>
							<p class="text-muted">Check and manage your upcoming patient appointments.</p>
							<div class="mt-4">
								<span class="btn btn-warning text-dark rounded-pill px-4 fw-bold">View Schedule <i class="fas fa-arrow-right ms-2"></i></span>
							</div>
						</div>
					</div>
				</a>
			</div>
		</div>
	</div>

</body>
</html>