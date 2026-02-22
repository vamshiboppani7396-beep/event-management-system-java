package com.cems.controller.coordinator;

import com.cems.service.impl.EventServiceImpl;

import java.io.IOException;

import com.cems.entity.Event;
import com.cems.service.EventService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/coordinator/add-event")

public class AddEventServlet extends HttpServlet {

    private EventService eventService = new EventServiceImpl();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("add-event.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Event event = new Event();
        event.setTitle(request.getParameter("title"));
        event.setDescription(request.getParameter("description"));
        event.setLocation(request.getParameter("location"));
        event.setEventDate(java.time.LocalDate.parse(request.getParameter("date")));

        eventService.addEvent(event);
        response.sendRedirect("view-events");
    }
}
