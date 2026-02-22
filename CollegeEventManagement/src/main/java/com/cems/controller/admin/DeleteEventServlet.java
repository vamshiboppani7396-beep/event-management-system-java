package com.cems.controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

import com.cems.service.EventService;
import com.cems.service.impl.EventServiceImpl;

@WebServlet("/admin/deleteEvent")
public class DeleteEventServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int eventId = Integer.parseInt(req.getParameter("id"));

        EventService service = new EventServiceImpl();
        service.deleteEvent(eventId);

        resp.sendRedirect(req.getContextPath() + "/admin/viewEvents");
    }
}
