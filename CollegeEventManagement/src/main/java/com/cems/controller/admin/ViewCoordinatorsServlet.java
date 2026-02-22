package com.cems.controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

import com.cems.entity.User;
import com.cems.service.UserService;
import com.cems.service.impl.UserServiceImpl;

@WebServlet("/admin/viewCoordinators")
public class ViewCoordinatorsServlet extends HttpServlet {

    private final UserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<User> coordinators = userService.getUsersByRole("COORDINATOR");

        request.setAttribute("coordinators", coordinators);
        request.getRequestDispatcher("/admin/viewcoordinators.jsp")
               .forward(request, response);
    }
}
