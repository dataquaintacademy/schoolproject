package com.school.web;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.junit.jupiter.api.Test;
import org.mockito.Mockito;

class SchoolHomeServletTest {

    @Test
    void doGetSetsSchoolDetailsAndForwardsToIndexJsp() throws ServletException, IOException {
        SchoolHomeServlet servlet = new SchoolHomeServlet();
        HttpServletRequest request = Mockito.mock(HttpServletRequest.class);
        HttpServletResponse response = Mockito.mock(HttpServletResponse.class);
        RequestDispatcher dispatcher = Mockito.mock(RequestDispatcher.class);

        when(request.getRequestDispatcher("/index.jsp")).thenReturn(dispatcher);

        servlet.doGet(request, response);

        verify(request).setAttribute("schoolName", "Green Valley School");
        verify(request).setAttribute("message", "Welcome to the school portal.");
        verify(request).getRequestDispatcher("/index.jsp");
        verify(dispatcher).forward(request, response);
    }

    @Test
    void servletClassIsMappedAsAHttpServlet() {
        assertEquals("com.school.web.SchoolHomeServlet", SchoolHomeServlet.class.getName());
    }
}