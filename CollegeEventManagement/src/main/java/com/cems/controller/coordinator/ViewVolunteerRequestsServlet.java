package com.cems.controller.coordinator;

import java.io.IOException;
import java.util.List;

import com.cems.entity.User;
import com.cems.entity.VolunteerEvent;
import com.cems.service.VolunteerEventService;
import com.cems.service.impl.VolunteerEventServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/coordinator/view-volunteer-requests")
public class ViewVolunteerRequestsServlet extends HttpServlet {

    
	private final VolunteerEventService volunteerEventService =
            new VolunteerEventServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        // 🔐 Session check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        // 🔐 Role check
        if (!"COORDINATOR".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/access-denied.jsp");
            return;
        }

        // ✅ Fetch pending volunteer requests
        List<VolunteerEvent> pendingRequests =
                volunteerEventService.getPendingAssignments();

        request.setAttribute("requests", pendingRequests);

        // ✅ Forward to JSP
        request.getRequestDispatcher(
            "/coordinator/view-volunteer-requests.jsp"
        ).forward(request, response);
    }
}
