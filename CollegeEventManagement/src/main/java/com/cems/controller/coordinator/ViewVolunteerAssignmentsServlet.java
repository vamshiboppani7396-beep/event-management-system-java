package com.cems.controller.coordinator;

import com.cems.service.impl.VolunteerEventServiceImpl;

import java.io.IOException;

import com.cems.service.VolunteerEventService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;


@WebServlet("/coordinator/view-volunteer-assignments")

public class ViewVolunteerAssignmentsServlet extends HttpServlet {

    private VolunteerEventService service = new VolunteerEventServiceImpl();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("assignments",
                service.getAllVolunteerEventMappings());

        request.getRequestDispatcher("view-volunteer-assignments.jsp")
               .forward(request, response);
    }
}
