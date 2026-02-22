package com.cems.controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.time.LocalDate;

import com.cems.entity.Event;
import com.cems.service.EventService;
import com.cems.service.impl.EventServiceImpl;

@WebServlet("/admin/editEvent")
public class AdminEditEventServlet extends HttpServlet {

    private final EventService eventService = new EventServiceImpl();

    // 1️⃣ Load event into form
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        Event event = eventService.getEventById(id);

        req.setAttribute("event", event);
        req.getRequestDispatcher("/admin/edit-event.jsp").forward(req, resp);
    }

    // 2️⃣ Update event
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));

        Event event = eventService.getEventById(id);
        event.setTitle(req.getParameter("title"));
        event.setDescription(req.getParameter("description"));

        // ✅ Correct method name
        event.setEventDate(LocalDate.parse(req.getParameter("date")));

        eventService.updateEvent(event);

        resp.sendRedirect(req.getContextPath() + "/admin/viewEvents");
    }
}