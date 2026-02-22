package com.cems.controller.volunteer;

import java.io.IOException;
import java.util.List;

import com.cems.entity.Event;
import com.cems.entity.User;
import com.cems.entity.VolunteerEvent;
import com.cems.service.EventService;
import com.cems.service.VolunteerEventService;
import com.cems.service.impl.EventServiceImpl;
import com.cems.service.impl.VolunteerEventServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/volunteer/dashboard")
public class VolunteerDashboardServlet extends HttpServlet {

    private VolunteerEventService veService = new VolunteerEventServiceImpl();
    private EventService eventService = new EventServiceImpl(); // instance

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        User volunteer = (User) req.getSession().getAttribute("user");
        if (volunteer == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // ✅ Fetch available events (not registered yet)
        List<Event> availableEvents = eventService.getAllEventsNotRegisteredBy(volunteer.getId());

        // ✅ Fetch assigned events for this volunteer
        List<VolunteerEvent> assignedEvents = veService.getAssignedEvents(volunteer.getId());

        req.setAttribute("availableEvents", availableEvents);
        req.setAttribute("assignedEvents", assignedEvents);

        req.getRequestDispatcher("/volunteer/dashboard.jsp").forward(req, res);
    }
}
