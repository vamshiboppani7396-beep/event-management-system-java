package com.cems.controller.admin;

import com.cems.service.impl.UserServiceImpl;

import java.io.IOException;

import com.cems.entity.User;
import com.cems.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/coordinator/editVolunteer")
public class EditVolunteerServlet extends HttpServlet {

    private UserService userService = new UserServiceImpl();

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        User user = userService.getUserById(id);

        request.setAttribute("volunteer", user);
        request.getRequestDispatcher(
                "/coordinator/editVolunteer.jsp")
                .forward(request, response);
    }

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        User user = userService.getUserById(id);
        user.setName(request.getParameter("name"));
        user.setEmail(request.getParameter("email"));

        userService.updateUser(user);

        response.sendRedirect(request.getContextPath()
                + "/coordinator/viewVolunteers");
    }
}


