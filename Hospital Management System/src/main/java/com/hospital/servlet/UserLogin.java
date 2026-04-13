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

@WebServlet("/user_login")
public class UserLogin extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String email = req.getParameter("email");
            String password = req.getParameter("password");

            UserDAO dao = new UserDAO(DBConnect.getConn());
            User user = dao.login(email, password);

            HttpSession session = req.getSession();

            if (user != null) {
                session.setAttribute("userObj", user);
                resp.sendRedirect("index.jsp");
            } else {
                session.setAttribute("errorMsg", "Invalid email or password.");
                resp.sendRedirect("user_login.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            HttpSession session = req.getSession();
            session.setAttribute("errorMsg", "Login failed due to a server error.");
            resp.sendRedirect("user_login.jsp");
        }
    }
}
