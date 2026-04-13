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
<title>Patient List</title>
<%@include file="../component/all_css.jsp"%>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}
</style>
</head>
<body>
	<%@include file="navbar.jsp"%>

	<c:if test="${empty doctObj }">
		<c:redirect url="../doctor_login.jsp"></c:redirect>
	</c:if>

	<div class="container p-3">
		<div class="row">
			<div class="col-md-12">
				<div class="card paint-card">
					<div class="card-body">
						<p class="text-center fs-3">Patient List</p>
						<c:if test="${not empty errorMsg }">
							<p class="text-center text-danger fs-4">${errorMsg}</p>
							<c:remove var="errorMsg" scope="session" />
						</c:if>
						<c:if test="${not empty succMsg }">
							<p class="text-center text-success fs-4">${succMsg}</p>
							<c:remove var="succMsg" scope="session" />
						</c:if>
						<table class="table table-bordered table-striped">
							<thead>
								<tr>
									<th>Full Name</th>
									<th>Gender</th>
									<th>Age</th>
									<th>Appoint Date</th>
									<th>Diseases</th>
									<th>Status</th>
									<th>Action</th>
								</tr>
							</thead>
							<tbody>
								<%
								com.hospital.model.Doctor d = (com.hospital.model.Doctor) session.getAttribute("doctObj");
								AppointmentDAO dao = new AppointmentDAO(DBConnect.getConn());
								List<Appointment> list = dao.getAllAppointmentByDoctorLogin(d.getId());
								for (Appointment ap : list) {
								%>
								<tr>
									<td><%=ap.getFullName()%></td>
									<td><%=ap.getGender()%></td>
									<td><%=ap.getAge()%></td>
									<td><%=ap.getAppointDate()%></td>
									<td><%=ap.getDiseases()%></td>
									<td>
										<% if ("Pending".equals(ap.getStatus())) { %>
											<span class="badge bg-warning text-dark">Pending</span>
										<% } else { %>
											<%=ap.getStatus()%>
										<% } %>
									</td>
									<td>
										<% if ("Pending".equals(ap.getStatus())) { %>
											<button class="btn btn-sm btn-success" data-bs-toggle="modal" data-bs-target="#exampleModal<%=ap.getId()%>">Update</button>
										<% } else { %>
											Done
										<% } %>
									</td>
								</tr>
								
								<!-- Modal -->
								<div class="modal fade" id="exampleModal<%=ap.getId()%>" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
								  <div class="modal-dialog">
								    <div class="modal-content">
								      <div class="modal-header">
								        <h5 class="modal-title" id="exampleModalLabel">Update Patient Status</h5>
								        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
								      </div>
								      <div class="modal-body">
								        <form action="../updateStatus" method="post">
								        	<input type="hidden" name="id" value="<%=ap.getId()%>">
								        	<input type="hidden" name="doctId" value="<%=d.getId()%>">
								        	<div class="form-group">
								        		<label>Comment</label>
								        		<textarea name="comm" class="form-control" rows="3"></textarea>
								        	</div>
								        	<div class="text-center mt-3">
								        		<button type="submit" class="btn btn-primary">Update</button>
								        	</div>
								        </form>
								      </div>
								      <div class="modal-footer">
								        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
								      </div>
								    </div>
								  </div>
								</div>
								
								<%
								}
								%>
							</tbody>
						</table>
					</div>
				</div>
			</div>
		</div>
	</div>

</body>
</html>
