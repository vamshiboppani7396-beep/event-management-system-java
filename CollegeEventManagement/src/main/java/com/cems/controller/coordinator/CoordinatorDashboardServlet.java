package com.cems.controller.coordinator;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
@WebServlet("/coordinator/dashboard")
public class CoordinatorDashboardServlet extends HttpServlet {



    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("coordinator-dashboard.jsp")
               .forward(request, response);
    }
}
