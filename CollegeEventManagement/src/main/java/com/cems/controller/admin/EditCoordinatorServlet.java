package com.cems.controller.admin;

import java.io.IOException;
import com.cems.entity.User;
import com.cems.service.UserService;
import com.cems.service.impl.UserServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/admin/editcoordinator")
public class EditCoordinatorServlet extends HttpServlet {

    private final UserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        User coordinator = userService.getUserById(id);

        if (coordinator == null || !"COORDINATOR".equals(coordinator.getRole())) {
            response.sendRedirect(request.getContextPath() + "/admin/viewcoordinators");
            return;
        }

        request.setAttribute("coordinator", coordinator);
        request.getRequestDispatcher("/admin/editcoordinator.jsp").forward(request, response);
    }
}
