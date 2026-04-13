package com.hospital.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.hospital.dao.SpecialistDAO;
import com.hospital.util.DBConnect;

@WebServlet("/addSpecialist")
public class AddSpecialist extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String specName = req.getParameter("specName");

        SpecialistDAO dao = new SpecialistDAO(DBConnect.getConn());
        boolean f = dao.addSpecialist(specName);

        HttpSession session = req.getSession();
        if (f) {
            session.setAttribute("succMsg", "Specialist Added");
        } else {
            session.setAttribute("errorMsg", "Something went wrong");
        }
        resp.sendRedirect("admin/index.jsp");
    }
}
