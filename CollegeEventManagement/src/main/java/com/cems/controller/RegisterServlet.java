package com.cems.controller;

import com.cems.entity.User;
import com.cems.service.UserService;
import com.cems.service.impl.UserServiceImpl;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserService userService = new UserServiceImpl();

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        // 1️⃣ Check duplicate email
        if (userService.emailExists(email)) {
            response.sendRedirect("register.jsp?msg=exists");
            return;
        }

        // 2️⃣ Create user
        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password); // later you can hash
        user.setRole(role);

        userService.registerUser(user);

        response.sendRedirect("login.jsp?msg=registered");
    }
}
