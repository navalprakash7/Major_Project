package com.hospital.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.hospital.dao.UserDAO;
import com.hospital.model.User;
import com.hospital.util.DBConnect;

@WebServlet("/user_register")
public class UserRegister extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String fullName = req.getParameter("full_name");
            String email = req.getParameter("email");
            String password = req.getParameter("password");

            if (fullName != null) fullName = fullName.trim();
            if (email != null) email = email.trim();
            if (password != null) password = password.trim();

            User u = new User(fullName, email, password);
            UserDAO dao = new UserDAO(DBConnect.getConn());

            HttpSession session = req.getSession();
            boolean f = dao.register(u);

            if (f) {
                session.setAttribute("succMsg", "Registration successful!");
                resp.sendRedirect("signup.jsp");
            } else {
                session.setAttribute("errorMsg", "Something went wrong on the server.");
                resp.sendRedirect("signup.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            HttpSession session = req.getSession();
            session.setAttribute("errorMsg", "Registration failed due to a server error.");
            resp.sendRedirect("signup.jsp");
        }
    }
}
