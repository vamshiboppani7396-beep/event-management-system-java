package com.cems.controller.coordinator;

import com.cems.service.impl.UserServiceImpl;

import java.io.IOException;

import com.cems.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/coordinator/view-volunteer-users")


public class ViewVolunteersServlet extends HttpServlet {

    private UserService userService = new UserServiceImpl();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("volunteers",
                userService.getAllVolunteers());

        request.getRequestDispatcher("view-volunteers.jsp")
               .forward(request, response);
    }
}
