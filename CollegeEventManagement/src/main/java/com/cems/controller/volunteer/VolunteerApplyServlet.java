package com.cems.controller.volunteer;

import java.io.IOException;

import com.cems.entity.User;
import com.cems.service.VolunteerEventService;
import com.cems.service.impl.VolunteerEventServiceImpl;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/volunteer/apply")
public class VolunteerApplyServlet extends HttpServlet {

    private VolunteerEventService service = new VolunteerEventServiceImpl();

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        User volunteer = (User) req.getSession().getAttribute("user");
        int eventId = Integer.parseInt(req.getParameter("eventId"));

        service.assignVolunteer(volunteer.getId(), eventId);

        resp.sendRedirect(req.getContextPath() + "/volunteer/my-requests");
    }
}
