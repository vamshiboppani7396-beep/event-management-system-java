package com.cems.controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.time.LocalDate;

import com.cems.entity.Event;
import com.cems.service.EventService;
import com.cems.service.impl.EventServiceImpl;

@WebServlet("/admin/addEvent")
public class AddEventServlet extends HttpServlet {

    private EventService service = new EventServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.getRequestDispatcher("/admin/addevent.jsp")
           .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String dateStr = req.getParameter("date");
        String location = req.getParameter("location"); // fetch from form

        LocalDate date = LocalDate.parse(dateStr);

        Event event = new Event();
        event.setTitle(title);
        event.setDescription(description);
        event.setEventDate(date);
        event.setLocation(location); // fixed typo and use the correct variable

        service.addEvent(event);

        resp.sendRedirect(req.getContextPath() + "/admin/viewEvents");
    }

}
