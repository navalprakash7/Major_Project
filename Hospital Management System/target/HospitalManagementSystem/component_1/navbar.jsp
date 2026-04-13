<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
	<div class="container-fluid">
		<a class="navbar-brand" href="index.jsp"><i
			class="fas fa-hospital-alt"></i> MEDI HOME</a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#navbarSupportedContent"
			aria-controls="navbarSupportedContent" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="navbarSupportedContent">
			<ul class="navbar-nav me-auto mb-2 mb-lg-0">

				<li class="nav-item"><a class="nav-link active"
					aria-current="page" href="index.jsp">HOME</a></li>
				<li class="nav-item"><a class="nav-link active"
					aria-current="page" href="user_appointment.jsp">APPOINTMENT</a></li>
				<li class="nav-item"><a class="nav-link active"
					aria-current="page" href="view_appointment.jsp">VIEW APPOINTMENT</a></li>

			</ul>

			<form class="d-flex">
				<c:if test="${empty userObj }">
					<div class="dropdown">
						<button class="btn btn-light dropdown-toggle" type="button"
							id="dropdownMenuButton1" data-bs-toggle="dropdown"
							aria-expanded="false">LOGIN</button>
						<ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
							<li><a class="dropdown-item" href="admin_login.jsp">ADMIN</a></li>
							<li><a class="dropdown-item" href="doctor_login.jsp">DOCTOR</a></li>
							<li><a class="dropdown-item" href="user_login.jsp">USER</a></li>
						</ul>
					</div>
					
				</c:if>

				<c:if test="${not empty userObj }">
					<div class="dropdown">
						<button class="btn btn-light dropdown-toggle" type="button"
							id="dropdownMenuButton1" data-bs-toggle="dropdown"
							aria-expanded="false">
							<i class="fa fa-user-circle"></i> ${userObj.fullName }
						</button>
						<ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
							<li><a class="dropdown-item" href="change_password.jsp">Change Password</a></li>
							<li><a class="dropdown-item" href="userLogout">Logout</a></li>
						</ul>
					</div>
				</c:if>
			</form>
		</div>
	</div>
</nav>
