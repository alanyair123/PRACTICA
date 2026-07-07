package com.example.practica;

import java.io.File;
import java.io.IOException;
import java.util.UUID;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/VideojuegoServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1,
        maxFileSize = 1024 * 1024 * 10,
        maxRequestSize = 1024 * 1024 * 100
)
public class VideojuegoServlet extends HttpServlet {

    // LO QUE TE FALTABA: Ahora maneja las visitas directas desde la URL
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("formulario.jsp").forward(request, response);
    }

    // Lo que ya tenías bien: Procesa los datos del formulario al presionar el botón enviar
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String titulo = request.getParameter("titulo");
        String genero = request.getParameter("genero");
        double precio = Double.parseDouble(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));

        Part filePart = request.getPart("imagen");
        String imagenNombre = filePart.getSubmittedFileName();

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();
        filePart.write(uploadPath + File.separator + imagenNombre);

        String prefijo = (titulo.length() >= 3) ? titulo.substring(0, 3).toUpperCase() : "GAM";
        String codigoSku = prefijo + "-" + genero.toUpperCase().substring(0, 2) + "-" + UUID.randomUUID().toString().substring(0, 5).toUpperCase();

        Videojuego nuevoJuego = new Videojuego(titulo, genero, precio, stock, imagenNombre, codigoSku);

        request.setAttribute("juego", nuevoJuego);

        request.getRequestDispatcher("WEB-INF/views/mostrarInfo.jsp").forward(request, response);
    }
}