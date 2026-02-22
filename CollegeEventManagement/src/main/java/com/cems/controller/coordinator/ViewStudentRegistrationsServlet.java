package com.cems.controller.coordinator;

import java.io.IOException;
import java.util.List;

import com.cems.entity.Registration;
import com.cems.entity.User;
import com.cems.service.UserService;
import com.cems.service.impl.RegistrationServiceImpl;
import com.cems.service.RegistrationService;
import com.cems.service.impl.UserServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/coordinator/view-student-registrations")
public class ViewStudentRegistrationsServlet extends HttpServlet {

    private RegistrationService registrationService = new RegistrationServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Registration> studentRegs = registrationService.getAllStudentRegistrations();

        request.setAttribute("studentRegs", studentRegs);
        request.getRequestDispatcher("/coordinator/view-student-registrations.jsp")
               .forward(request, response);
    }
}