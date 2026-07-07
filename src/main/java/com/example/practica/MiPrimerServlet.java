package com.example.practica;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "miPrimerServlet",value = "/miPrimerServlet")
public class MiPrimerServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("Hola desde mi primer servlet 2");
}

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");

        Persona persona = new Persona(name, email);


        System.out.println("Hola  " +name);

        req.setAttribute("persona",persona);
        req.getRequestDispatcher("/WEB-INF/views/mostrarInfo.jsp").forward(req,resp);
    }
}
