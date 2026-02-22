package com.cems.controller.coordinator;

import com.cems.service.impl.RegistrationServiceImpl;
import com.cems.service.RegistrationService;
import com.cems.entity.Registration;
import com.cems.entity.User;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/coordinator/update-student-registration")
public class UpdateStudentRegistrationStatusServlet extends HttpServlet {

    private final RegistrationService registrationService =
            new RegistrationServiceImpl();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        if (!"COORDINATOR".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/access-denied.jsp");
            return;
        }

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Registration.RegistrationStatus status =
                Registration.RegistrationStatus.valueOf(
                    request.getParameter("status").toUpperCase()
                );

            registrationService.updateStatus(id, status);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(
                request.getContextPath() +
                "/coordinator/coordinator-dashboard.jsp?page=view-registrations&error=invalid"
            );
            return;
        }

        response.sendRedirect(
            request.getContextPath() +
            "/coordinator/coordinator-dashboard.jsp?page=view-registrations&msg=updated"
        );
    }
}