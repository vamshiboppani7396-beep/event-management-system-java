package com.cems.controller.coordinator;

import java.io.IOException;

import com.cems.entity.Event;
import com.cems.service.EventService;
import com.cems.service.impl.EventServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/coordinator/edit-event")
public class EditEventServlet extends HttpServlet {

    private EventService eventService = new EventServiceImpl();

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        Event event = eventService.getEventById(id);

        request.setAttribute("event", event);
        request.getRequestDispatcher("/coordinator/edit-event.jsp")
               .forward(request, response);
    }

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String location = request.getParameter("location");

        Event event = eventService.getEventById(id);

        event.setTitle(title);
        event.setDescription(description);
        event.setEventDate(java.time.LocalDate.parse(request.getParameter("date")));
        event.setLocation(location);

        eventService.updateEvent(event);

        response.sendRedirect(request.getContextPath() + "/coordinator/view-events");
    }
}
