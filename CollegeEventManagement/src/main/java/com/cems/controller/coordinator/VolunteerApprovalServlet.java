package com.cems.controller.coordinator;

import java.io.IOException;

import com.cems.entity.VolunteerEvent;
import com.cems.service.VolunteerEventService;
import com.cems.service.impl.VolunteerEventServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/coordinator/approve-volunteer")
public class VolunteerApprovalServlet extends HttpServlet {

    private VolunteerEventService volunteerEventService;

    @Override
    public void init() throws ServletException {
        volunteerEventService = new VolunteerEventServiceImpl();
    }

    // Handle POST requests (Approve / Reject)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");
        String action = request.getParameter("action");

        if (idParam == null || action == null) {
            response.sendRedirect(request.getContextPath() + "/coordinator/view-volunteers");
            return;
        }

        int volunteerEventId;
        try {
            volunteerEventId = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/coordinator/view-volunteers");
            return;
        }

        if ("APPROVE".equalsIgnoreCase(action)) {
            volunteerEventService.updateStatus(
                    volunteerEventId,
                    VolunteerEvent.VolunteerStatus.APPROVED
            );
        } else if ("REJECT".equalsIgnoreCase(action)) {
            volunteerEventService.updateStatus(
                    volunteerEventId,
                    VolunteerEvent.VolunteerStatus.REJECTED
            );
        }

        // Redirect back to the volunteers list after action
        response.sendRedirect(request.getContextPath() + "/coordinator/view-volunteers");
    }

    // Handle GET requests safely (redirect to volunteer list)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/coordinator/view-volunteers");
    }
}