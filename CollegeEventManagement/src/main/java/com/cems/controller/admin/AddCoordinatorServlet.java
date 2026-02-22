package com.cems.controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

import com.cems.entity.User;
import com.cems.service.UserService;
import com.cems.service.impl.UserServiceImpl;

@WebServlet("/admin/addCoordinator")
public class AddCoordinatorServlet extends HttpServlet {

    private final UserService userService = new UserServiceImpl();

    // 1️⃣ Show Add Coordinator Page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/admin/addcoordinator.jsp")
               .forward(request, response);
    }

    // 2️⃣ Save Coordinator
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User coordinator = new User();
        coordinator.setName(name);
        coordinator.setEmail(email);
        coordinator.setPassword(password); // (hash later)
        coordinator.setRole("COORDINATOR");

        userService.registerUser(coordinator);

        response.sendRedirect(request.getContextPath() + "/admin/viewcoordinators");
    }
}
