package com.cems.controller.volunteer;

import java.io.IOException;

import com.cems.entity.Event;
import com.cems.entity.User;
import com.cems.entity.VolunteerEvent;
import com.cems.entity.VolunteerEvent.VolunteerStatus;
import com.cems.service.EventService;
import com.cems.service.VolunteerEventService;
import com.cems.service.impl.EventServiceImpl;
import com.cems.service.impl.VolunteerEventServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/register-event")
public class RegisterVolunteerForEventServlet extends HttpServlet {

    private EventService eventService = new EventServiceImpl();
    private VolunteerEventService volunteerEventService = new VolunteerEventServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        User volunteer = (User) session.getAttribute("user");

        int eventId;
        try {
            eventId = Integer.parseInt(request.getParameter("id"));
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/volunteer/dashboard?msg=Invalid+Event+ID");
            return;
        }

        Event event = eventService.getEventById(eventId);
        if (event == null) {
            response.sendRedirect(request.getContextPath() + "/volunteer/dashboard?msg=Event+not+found");
            return;
        }

        // Prevent duplicate registration
        if (volunteerEventService.exists(volunteer.getId(), eventId)) {
            response.sendRedirect(request.getContextPath() + "/volunteer/dashboard?msg=Already+registered");
            return;
        }

        VolunteerEvent ve = new VolunteerEvent();
        ve.setVolunteer(volunteer);
        ve.setEvent(event);
        ve.setStatus(VolunteerStatus.PENDING);

        volunteerEventService.save(ve);

        response.sendRedirect(request.getContextPath() + "/volunteer/dashboard?msg=Registration+submitted+and+pending");
    }
}
