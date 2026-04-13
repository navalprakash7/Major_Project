package com.hospital.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.hospital.dao.DoctorDAO;
import com.hospital.model.Doctor;
import com.hospital.util.DBConnect;

@WebServlet("/doctorLogin")
public class DoctorLogin extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String email = req.getParameter("email");
            String password = req.getParameter("password");

            DoctorDAO dao = new DoctorDAO(DBConnect.getConn());
            Doctor doctor = dao.login(email, password);

            HttpSession session = req.getSession();

            if (doctor != null) {
                session.setAttribute("doctObj", doctor);
                resp.sendRedirect("doctor/index.jsp");
            } else {
                session.setAttribute("errorMsg", "Invalid email or password.");
                resp.sendRedirect("doctor_login.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
