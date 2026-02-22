package com.cems.controller.coordinator;

import java.io.IOException;
import java.util.List;

import com.cems.entity.Event;
import com.cems.entity.User;
import com.cems.service.EventService;
import com.cems.service.impl.EventServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/coordinator/view-events")
public class ViewEventsServlet extends HttpServlet {

    private final EventService eventService = new EventServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        // 🔐 Session check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        // 🔐 Role check
        if (!"COORDINATOR".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/access-denied.jsp");
            return;
        }

        // ✅ Fetch data
        List<Event> events = eventService.getAllEvents();

        request.setAttribute("events", events);

        // ✅ Absolute JSP path
        request.getRequestDispatcher("/coordinator/view-events.jsp")
               .forward(request, response);
    }
}
