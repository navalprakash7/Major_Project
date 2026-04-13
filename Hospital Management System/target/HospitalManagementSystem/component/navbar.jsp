<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary sticky-top">
	<div class="container-fluid">
		<a class="navbar-brand fw-bold" href="index.jsp">
			<i class="fas fa-hospital-user"></i> MEDI HOME
		</a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#navbarSupportedContent"
			aria-controls="navbarSupportedContent" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="navbarSupportedContent">
			<ul class="navbar-nav me-auto mb-2 mb-lg-0">
				<li class="nav-item"><a class="nav-link active"
					aria-current="page" href="index.jsp"><i class="fas fa-home"></i> HOME</a></li>
				<li class="nav-item"><a class="nav-link"
					href="user_appointment.jsp"><i class="fas fa-calendar-plus"></i> APPOINTMENT</a></li>
				<li class="nav-item"><a class="nav-link"
					href="view_appointment.jsp"><i class="fas fa-calendar-alt"></i> VIEW APPOINTMENT</a></li>
			</ul>

			<div class="d-flex">
				<c:if test="${empty userObj}">
					<div class="dropdown">
						<button class="btn btn-outline-light dropdown-toggle" type="button"
							id="loginDropdown" data-bs-toggle="dropdown"
							aria-expanded="false">
							<i class="fas fa-sign-in-alt"></i> LOGIN
						</button>
						<ul class="dropdown-menu dropdown-menu-end shadow border-0" aria-labelledby="loginDropdown">
							<li><a class="dropdown-item py-2" href="admin_login.jsp"><i class="fas fa-user-shield me-2"></i>ADMIN</a></li>
							<li><a class="dropdown-item py-2" href="doctor_login.jsp"><i class="fas fa-user-md me-2"></i>DOCTOR</a></li>
							<li><a class="dropdown-item py-2" href="user_login.jsp"><i class="fas fa-user me-2"></i>USER</a></li>
						</ul>
					</div>
					<a href="signup.jsp" class="btn btn-light ms-2"><i class="fas fa-user-plus"></i> SIGNUP</a>
				</c:if>

				<c:if test="${not empty userObj}">
					<div class="dropdown">
						<button class="btn btn-light dropdown-toggle shadow-sm" type="button"
							id="userDropdown" data-bs-toggle="dropdown"
							aria-expanded="false">
							<i class="fas fa-user-circle"></i> ${userObj.fullName}
						</button>
						<ul class="dropdown-menu dropdown-menu-end shadow border-0" aria-labelledby="userDropdown">
							<li><a class="dropdown-item py-2" href="change_password.jsp"><i class="fas fa-key me-2"></i>Change Password</a></li>
							<li><hr class="dropdown-divider"></li>
							<li><a class="dropdown-item py-2 text-danger" href="userLogout"><i class="fas fa-sign-out-alt me-2"></i>Logout</a></li>
						</ul>
					</div>
				</c:if>
			</div>
		</div>
	</div>
</nav>
