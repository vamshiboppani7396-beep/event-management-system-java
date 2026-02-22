package com.cems.controller.volunteer;

import com.cems.service.impl.EventServiceImpl;

import java.io.IOException;
import java.util.List;

import com.cems.entity.Event;
import com.cems.service.EventService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/volunteer-events")
public class VolunteerEventServlet extends HttpServlet {

    private EventService eventService = new EventServiceImpl();

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        List<Event> events = eventService.getAllEvents();
        request.setAttribute("events", events);
        request.getRequestDispatcher("events.jsp")
               .forward(request, response);
    }
}
