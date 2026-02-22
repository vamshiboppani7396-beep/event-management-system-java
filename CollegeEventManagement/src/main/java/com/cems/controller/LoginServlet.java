package com.cems.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

import com.cems.entity.User;
import com.cems.service.UserService;
import com.cems.service.impl.UserServiceImpl;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        UserService service = new UserServiceImpl();
        User user = service.login(email, password);

        if (user != null) {

            HttpSession session = req.getSession(true);

            session.setAttribute("user", user);
            session.setAttribute("userId", user.getId());
            session.setAttribute("studentId", user.getId()); // ✅ IMPORTANT
            session.setAttribute("role", user.getRole());

            String role = user.getRole();

            if ("ADMIN".equalsIgnoreCase(role)) {
                resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
            } 
            else if ("STUDENT".equalsIgnoreCase(role)) {
                resp.sendRedirect(req.getContextPath() + "/student/events");
            } 
            else if ("COORDINATOR".equalsIgnoreCase(role)) {
                resp.sendRedirect(req.getContextPath() + "/coordinator/dashboard");
            }
            else if ("VOLUNTEER".equalsIgnoreCase(role)) {
                resp.sendRedirect(req.getContextPath() + "/volunteer/dashboard");
            }

        } else {
            // ❌ invalid login
            resp.sendRedirect(req.getContextPath() + "/login.jsp?error=invalid");
        }
    }
}
