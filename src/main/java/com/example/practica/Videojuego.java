package com.example.practica;
public class Videojuego {
    private String titulo;
    private String genero;
    private double precio;
    private int stock;
    private String imagenNombre;
    private String codigoSku;


    public Videojuego(String titulo, String genero, double precio, int stock, String imagenNombre, String codigoSku) {
        this.titulo = titulo;
        this.genero = genero;
        this.precio = precio;
        this.stock = stock;
        this.imagenNombre = imagenNombre;
        this.codigoSku = codigoSku;
    }

    public String getTitulo() { return titulo; }
    public String getGenero() { return genero; }
    public double getPrecio() { return precio; }
    public int getStock() { return stock; }
    public String getImagenNombre() { return imagenNombre; }
    public String getCodigoSku() { return codigoSku; }
}
