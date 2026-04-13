<%@page import="com.hospital.model.Doctor"%>
<%@page import="java.util.List"%>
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
<title>User Appointment</title>
<%@include file="component/all_css.jsp"%>
<style type="text/css">
.appointment-card {
	border-radius: 15px;
	border: none;
	overflow: hidden;
}

.appointment-header {
	background-color: var(--primary-color);
	color: white;
	padding: 25px;
	text-align: center;
}

.form-label {
	font-weight: 600;
	color: #495057;
}

.form-control:focus, .form-select:focus {
	box-shadow: 0 0 0 0.25rem rgba(13, 110, 253, 0.15);
	border-color: var(--primary-color);
}
</style>
</head>
<body class="bg-light">
	<%@include file="component/navbar.jsp"%>

	<div class="container py-5">
		<div class="row">
			<div class="col-md-8 mx-auto">
				<div class="card paint-card appointment-card shadow">
					<div class="appointment-header">
						<i class="fas fa-calendar-plus fa-3x mb-3"></i>
						<h3 class="fw-bold mb-0">Book An Appointment</h3>
						<p class="mb-0 text-white-50">Fill in the details below to schedule your visit</p>
					</div>
					<div class="card-body p-4 p-md-5">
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

						<form class="row g-4" action="addAppointment" method="post">
							<input type="hidden" name="userid" value="${userObj.id}">

							<div class="col-md-6">
								<label class="form-label">Full Name</label>
								<div class="input-group">
									<span class="input-group-text bg-light"><i class="fas fa-user text-muted"></i></span>
									<input type="text" class="form-control bg-light" name="fullname" placeholder="Enter your full name" required>
								</div>
							</div>

							<div class="col-md-6">
								<label class="form-label">Gender</label>
								<div class="input-group">
									<span class="input-group-text bg-light"><i class="fas fa-venus-mars text-muted"></i></span>
									<select class="form-select bg-light" name="gender" required>
										<option value="" selected disabled>Choose gender</option>
										<option value="male">Male</option>
										<option value="female">Female</option>
									</select>
								</div>
							</div>

							<div class="col-md-6">
								<label class="form-label">Age</label>
								<div class="input-group">
									<span class="input-group-text bg-light"><i class="fas fa-birthday-cake text-muted"></i></span>
									<input type="number" class="form-control bg-light" name="age" placeholder="Enter age" required>
								</div>
							</div>

							<div class="col-md-6">
								<label class="form-label">Appointment Date</label>
								<div class="input-group">
									<span class="input-group-text bg-light"><i class="fas fa-calendar-alt text-muted"></i></span>
									<input type="date" class="form-control bg-light" name="appoint_date" required>
								</div>
							</div>

							<div class="col-md-6">
								<label class="form-label">Email Address</label>
								<div class="input-group">
									<span class="input-group-text bg-light"><i class="fas fa-envelope text-muted"></i></span>
									<input type="email" class="form-control bg-light" name="email" placeholder="example@mail.com" required>
								</div>
							</div>

							<div class="col-md-6">
								<label class="form-label">Phone Number</label>
								<div class="input-group">
									<span class="input-group-text bg-light"><i class="fas fa-phone text-muted"></i></span>
									<input type="text" class="form-control bg-light" name="phno" placeholder="Enter phone number" required>
								</div>
							</div>

							<div class="col-md-6">
								<label class="form-label">Diseases / Symptoms</label>
								<div class="input-group">
									<span class="input-group-text bg-light"><i class="fas fa-virus text-muted"></i></span>
									<input type="text" class="form-control bg-light" name="diseases" placeholder="e.g. Fever, Headache" required>
								</div>
							</div>

							<div class="col-md-6">
								<label class="form-label">Select Doctor</label>
								<div class="input-group">
									<span class="input-group-text bg-light"><i class="fas fa-user-md text-muted"></i></span>
									<select class="form-select bg-light" name="doct" required>
										<option value="" selected disabled>-- Choose Doctor --</option>
										<%
										DoctorDAO dao = new DoctorDAO(DBConnect.getConn());
										List<Doctor> list = dao.getAllDoctor();
										for (Doctor d : list) {
										%>
										<option value="<%=d.getId()%>"><%=d.getFullName()%> (<%=d.getSpecialist()%>)</option>
										<%
										}
										%>
									</select>
								</div>
							</div>

							<div class="col-md-12">
								<label class="form-label">Address</label>
								<div class="input-group">
									<span class="input-group-text bg-light"><i class="fas fa-map-marker-alt text-muted"></i></span>
									<textarea class="form-control bg-light" name="address" rows="3" placeholder="Enter your full address" required></textarea>
								</div>
							</div>

							<div class="col-md-12 d-grid mt-4">
								<c:if test="${empty userObj}">
									<a href="user_login.jsp" class="btn btn-primary btn-lg shadow-sm">Login to Book Appointment</a>
								</c:if>
								<c:if test="${not empty userObj}">
									<button type="submit" class="btn btn-primary btn-lg shadow-sm">Confirm Appointment</button>
								</c:if>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

							
</body>
</html>
