package com.hospital.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.hospital.dao.AppointmentDAO;
import com.hospital.model.Appointment;
import com.hospital.util.DBConnect;

@WebServlet("/addAppointment")
public class AppointmentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int userId = Integer.parseInt(req.getParameter("userid"));
        String fullName = req.getParameter("fullname");
        String gender = req.getParameter("gender");
        String age = req.getParameter("age");
        String appointDate = req.getParameter("appoint_date");
        String email = req.getParameter("email");
        String phNo = req.getParameter("phno");
        String diseases = req.getParameter("diseases");
        int doctorId = Integer.parseInt(req.getParameter("doct"));
        String address = req.getParameter("address");

        Appointment ap = new Appointment(userId, fullName, gender, age, appointDate, email, phNo, diseases, doctorId, address, "Pending");

        AppointmentDAO dao = new AppointmentDAO(DBConnect.getConn());
        HttpSession session = req.getSession();

        if (dao.addAppointment(ap)) {
            session.setAttribute("succMsg", "Appointment Successfully Booked");
            resp.sendRedirect("user_appointment.jsp");
        } else {
            session.setAttribute("errorMsg", "Something went wrong on the server");
            resp.sendRedirect("user_appointment.jsp");
        }
    }
}
