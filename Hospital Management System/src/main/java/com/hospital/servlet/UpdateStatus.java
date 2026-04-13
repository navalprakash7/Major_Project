package com.hospital.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.hospital.dao.AppointmentDAO;
import com.hospital.util.DBConnect;

@WebServlet("/updateStatus")
public class UpdateStatus extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            int doctId = Integer.parseInt(req.getParameter("doctId"));
            String comm = req.getParameter("comm");

            AppointmentDAO dao = new AppointmentDAO(DBConnect.getConn());
            HttpSession session = req.getSession();

            if (dao.updateCommentStatus(id, doctId, comm)) {
                session.setAttribute("succMsg", "Comment Updated");
                resp.sendRedirect("doctor/patient.jsp");
            } else {
                session.setAttribute("errorMsg", "Something went wrong on the server");
                resp.sendRedirect("doctor/patient.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
