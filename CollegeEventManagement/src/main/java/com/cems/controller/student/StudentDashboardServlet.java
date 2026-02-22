package com.cems.controller.student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

import com.cems.dao.EventDao;
import com.cems.dao.impl.EventDaoImpl;
import com.cems.entity.Event;

@WebServlet("/student/dashboard")
public class StudentDashboardServlet extends HttpServlet {

    private EventDao eventDao = new EventDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("studentId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        List<Event> events = eventDao.findAll();
        request.setAttribute("events", events);
        request.getRequestDispatcher("/student/dashboard.jsp").forward(request, response);
    }
}
