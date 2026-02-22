package com.cems.controller.coordinator;

import java.io.IOException;
import java.util.List;

import com.cems.entity.VolunteerEvent;
import com.cems.service.VolunteerEventService;
import com.cems.service.impl.VolunteerEventServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/coordinator/view-volunteers")
public class ViewVolunteerRegistrationsServlet extends HttpServlet {

    private final VolunteerEventService volunteerEventService =
            new VolunteerEventServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<VolunteerEvent> volunteerEvents =
                volunteerEventService.findAll(); 

        request.setAttribute("volunteerEvents", volunteerEvents);
        request.getRequestDispatcher("/coordinator/view-volunteers.jsp")
               .forward(request, response);
    }
}