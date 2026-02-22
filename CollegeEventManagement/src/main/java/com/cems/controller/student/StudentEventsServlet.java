package com.cems.controller.student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

import com.cems.dao.EventDao;
import com.cems.dao.RegistrationDao;
import com.cems.dao.impl.EventDaoImpl;
import com.cems.dao.impl.RegistrationDaoImpl;
import com.cems.entity.Event;
import com.cems.entity.Registration;

@WebServlet("/student/events")
public class StudentEventsServlet extends HttpServlet {

    private EventDao eventDao = new EventDaoImpl();
    private RegistrationDao regDao = new RegistrationDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("studentId") == null) {
            response.sendRedirect("../login.jsp");
            return;
        }

        int studentId = (int) session.getAttribute("studentId");

        List<Event> events = eventDao.findAll();

        List<Registration> regs = regDao.findByStudentId((long) studentId);

        List<Integer> registeredEventIds = regs.stream()
                .map(r -> r.getEvent().getId())
                .collect(Collectors.toList());

        request.setAttribute("events", events);
        request.setAttribute("registeredEventIds", registeredEventIds);

        request.getRequestDispatcher("/student/events.jsp")
               .forward(request, response);
    }
}
