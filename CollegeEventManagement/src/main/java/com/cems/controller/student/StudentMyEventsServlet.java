package com.cems.controller.student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

import com.cems.dao.RegistrationDao;
import com.cems.dao.impl.RegistrationDaoImpl;
import com.cems.entity.Registration;

@WebServlet("/student/my-events")
public class StudentMyEventsServlet extends HttpServlet {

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

        List<Registration> list =
                regDao.findByStudentId((long) studentId);

        request.setAttribute("registrations", list);
        request.getRequestDispatcher("/student/my-events.jsp")
               .forward(request, response);
    }
}
