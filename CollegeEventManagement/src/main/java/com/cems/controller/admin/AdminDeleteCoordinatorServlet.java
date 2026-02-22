package com.cems.controller.admin;

import java.io.IOException;

import com.cems.service.UserService;
import com.cems.service.impl.UserServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/admin/deleteCoordinator")
public class AdminDeleteCoordinatorServlet extends HttpServlet {

    private final UserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        userService.deleteUser(id);

        response.sendRedirect(request.getContextPath() + "/admin/viewCoordinators");
    }
}
