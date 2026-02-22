package com.cems.controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

import com.cems.entity.Event;
import com.cems.service.EventService;
import com.cems.service.impl.EventServiceImpl;

@WebServlet("/admin/viewEvents")
public class ViewEventsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        EventService service = new EventServiceImpl();
        List<Event> events = service.getAllEvents();

        req.setAttribute("events", events);
        req.getRequestDispatcher("/admin/viewEvents.jsp")
           .forward(req, resp);
    }
}
