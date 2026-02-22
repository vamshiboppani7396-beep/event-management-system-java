package com.cems.controller.admin;

import com.cems.service.impl.UserServiceImpl;

import java.io.IOException;
import java.util.List;

import com.cems.entity.User;
import com.cems.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/admin/viewStudents")
public class ViewStudentsServlet extends HttpServlet {

    private final UserService userService = new UserServiceImpl(); // or StudentService

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<User> students = userService.getUsersByRole("STUDENT"); // fetch all students
        request.setAttribute("students", students);
        request.getRequestDispatcher("/admin/viewStudents.jsp").forward(request, response);
    }
}

