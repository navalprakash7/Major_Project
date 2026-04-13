<%@page import="com.hospital.util.DBConnect"%>
<%@page import="com.hospital.dao.DoctorDAO"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Dashboard</title>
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
.bg-soft-info { background-color: rgba(13, 202, 240, 0.1); color: #0dcaf0; }
.bg-soft-warning { background-color: rgba(255, 193, 7, 0.1); color: #ffc107; }

.card-title {
	font-weight: 600;
	color: #495057;
}

.card-number {
	font-size: 2rem;
	font-weight: 700;
	margin-bottom: 0;
}
</style>
</head>
<body class="bg-light">
	<%@include file="navbar.jsp"%>

	<c:if test="${empty adminObj}">
		<c:redirect url="../admin_login.jsp"></c:redirect>
	</c:if>

	<div class="container py-5">
		<div class="d-flex align-items-center mb-5">
			<i class="fas fa-chart-line fa-2x text-primary me-3"></i>
			<h2 class="fw-bold mb-0">Admin Dashboard</h2>
		</div>

		<c:if test="${not empty errorMsg}">
			<div class="alert alert-danger alert-dismissible fade show mb-4" role="alert">
				<i class="fas fa-exclamation-circle me-2"></i> ${errorMsg}
				<button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
			</div>
			<c:remove var="errorMsg" scope="session" />
		</c:if>
		<c:if test="${not empty succMsg}">
			<div class="alert alert-success alert-dismissible fade show mb-4" role="alert">
				<i class="fas fa-check-circle me-2"></i> ${succMsg}
				<button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
			</div>
			<c:remove var="succMsg" scope="session" />
		</c:if>

		<%
		DoctorDAO dao = new DoctorDAO(DBConnect.getConn());
		%>
		
		<div class="row g-4">
			<!-- Doctors Card -->
			<div class="col-md-6 col-lg-3">
				<a href="doctor.jsp" class="text-decoration-none">
					<div class="card paint-card dashboard-card h-100 shadow-sm border-0">
						<div class="card-body text-center p-4">
							<div class="icon-box bg-soft-primary">
								<i class="fas fa-user-md fa-2x"></i>
							</div>
							<h5 class="card-title text-uppercase small letter-spacing-1">Doctors</h5>
							<p class="card-number text-primary"><%=dao.countDoctor()%></p>
						</div>
					</div>
				</a>
			</div>

			<!-- Users Card -->
			<div class="col-md-6 col-lg-3">
				<a href="patient.jsp" class="text-decoration-none">
					<div class="card paint-card dashboard-card h-100 shadow-sm border-0">
						<div class="card-body text-center p-4">
							<div class="icon-box bg-soft-success">
								<i class="fas fa-users fa-2x"></i>
							</div>
							<h5 class="card-title text-uppercase small letter-spacing-1">Patients</h5>
							<p class="card-number text-success"><%=dao.countUser()%></p>
						</div>
					</div>
				</a>
			</div>

			<!-- Appointments Card -->
			<div class="col-md-6 col-lg-3">
				<a href="patient.jsp" class="text-decoration-none">
					<div class="card paint-card dashboard-card h-100 shadow-sm border-0">
						<div class="card-body text-center p-4">
							<div class="icon-box bg-soft-info">
								<i class="fas fa-calendar-check fa-2x"></i>
							</div>
							<h5 class="card-title text-uppercase small letter-spacing-1">Appointments</h5>
							<p class="card-number text-info"><%=dao.countAppointment()%></p>
						</div>
					</div>
				</a>
			</div>

			<!-- Specialist Card -->
			<div class="col-md-6 col-lg-3">
				<div class="card paint-card dashboard-card h-100 shadow-sm border-0 cursor-pointer" 
					 data-bs-toggle="modal" data-bs-target="#specialistModal" style="cursor: pointer;">
					<div class="card-body text-center p-4">
						<div class="icon-box bg-soft-warning">
							<i class="fas fa-stethoscope fa-2x"></i>
						</div>
						<h5 class="card-title text-uppercase small letter-spacing-1">Specialists</h5>
						<p class="card-number text-warning"><%=dao.countSpecialist()%></p>
						<span class="badge bg-warning text-dark mt-2">Click to Add</span>
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- Specialist Modal -->
	<div class="modal fade" id="specialistModal" tabindex="-1" aria-labelledby="specialistModalLabel" aria-hidden="true">
		<div class="modal-dialog modal-dialog-centered">
			<div class="modal-content border-0 shadow-lg">
				<div class="modal-header bg-warning text-dark">
					<h5 class="modal-title fw-bold" id="specialistModalLabel"><i class="fas fa-plus-circle me-2"></i>Add New Specialist</h5>
					<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				</div>
				<div class="modal-body p-4">
					<form action="../addSpecialist" method="post">
						<div class="mb-3">
							<label class="form-label fw-bold">Specialist Name</label>
							<div class="input-group">
								<span class="input-group-text bg-light"><i class="fas fa-tag text-muted"></i></span>
								<input type="text" name="specName" class="form-control" placeholder="e.g. Cardiology, Neurology" required>
							</div>
						</div>
						<div class="d-grid mt-4">
							<button type="submit" class="btn btn-warning fw-bold shadow-sm">Add Specialist</button>
						</div>
					</form>
				</div>
			</div>
		</div>
	</div>

</body>
</html>
