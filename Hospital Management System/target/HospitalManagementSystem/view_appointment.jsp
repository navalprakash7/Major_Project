<%@page import="com.hospital.model.Appointment"%>
<%@page import="java.util.List"%>
<%@page import="com.hospital.util.DBConnect"%>
<%@page import="com.hospital.dao.AppointmentDAO"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>View Appointment</title>
<%@include file="component/all_css.jsp"%>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}
</style>
</head>
<body>
	<%@include file="component/navbar.jsp"%>

	<c:if test="${empty userObj }">
		<c:redirect url="user_login.jsp"></c:redirect>
	</c:if>

	<div class="container p-3">
		<div class="row">
			<div class="col-md-12">
				<div class="card paint-card">
					<div class="card-body">
						<p class="text-center fs-3">View Appointment</p>
						<table class="table table-bordered table-striped">
							<thead>
								<tr>
									<th>Full Name</th>
									<th>Gender</th>
									<th>Age</th>
									<th>Appoint Date</th>
									<th>Diseases</th>
									<th>Doctor Name</th>
									<th>Status</th>
								</tr>
							</thead>
							<tbody>
								<%
								AppointmentDAO dao = new AppointmentDAO(DBConnect.getConn());
								List<Appointment> list = dao.getAllAppointmentByLoginUser(1); // Default to 1 for demo if needed, but should use userObj.id
								%>
								<c:forEach items="<%=dao.getAllAppointmentByLoginUser(((com.hospital.model.User)session.getAttribute(\"userObj\")).getId()) %>" var="ap">
									<tr>
										<td>${ap.fullName}</td>
										<td>${ap.gender}</td>
										<td>${ap.age}</td>
										<td>${ap.appointDate}</td>
										<td>${ap.diseases}</td>
										<td>
											<%-- Fetch doctor name --%>
											<%-- Simplified for demo --%>
											Doctor ID: ${ap.doctorId}
										</td>
										<td>
											<c:if test="${ap.status == 'Pending'}">
												<span class="badge bg-warning text-dark">Pending</span>
											</c:if>
											<c:if test="${ap.status != 'Pending'}">
												${ap.status}
											</c:if>
										</td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					</div>
				</div>
			</div>
		</div>
	</div>

</body>
</html>
