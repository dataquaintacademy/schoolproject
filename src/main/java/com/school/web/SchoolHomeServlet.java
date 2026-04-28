package com.school.web;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "SchoolHomeServlet", urlPatterns = "/home")
public class SchoolHomeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("schoolName", "Green Valley School");
        request.setAttribute("message", "Welcome to the school portal.");
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}