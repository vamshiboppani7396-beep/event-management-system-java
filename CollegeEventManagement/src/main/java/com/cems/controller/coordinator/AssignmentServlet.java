package com.cems.controller.coordinator;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/coordinator/assignment-action")
public class AssignmentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String volunteerId = request.getParameter("volunteerId");
        String eventId = request.getParameter("eventId");

        // Simple validation
        if (volunteerId == null || eventId == null ||
            volunteerId.isEmpty() || eventId.isEmpty()) {

            response.sendRedirect(request.getContextPath() + 
                    "/coordinator/assignment.jsp?error=Missing Data");
            return;
        }

        
        System.out.println("Volunteer " + volunteerId + 
                           " assigned to Event " + eventId);

        response.sendRedirect(request.getContextPath() + 
                "/coordinator/assignment.jsp?success=Assigned Successfully");
    }
}