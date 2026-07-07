<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Videojuego Registrado</title>
    <style>
        :root {
            --primary: #6366f1;
            --bg: #f8fafc;
            --card: #ffffff;
            --text: #1e293b;
            --border: #e2e8f0;
            --success: #10b981;
        }
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: var(--bg);
            color: var(--text);
            padding: 40px 20px;
            display: flex;
            justify-content: center;
        }
        .container {
            background: var(--card);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 450px;
            text-align: center;
        }
        .badge {
            background-color: #ecfdf5;
            color: var(--success);
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: bold;
            display: inline-block;
            margin-bottom: 20px;
        }
        .juego-img {
            max-width: 100%;
            max-height: 220px;
            border-radius: 8px;
            margin-bottom: 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }
        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid var(--border);
            font-size: 15px;
        }
        .info-row strong { color: #0f172a; }
        .actions { margin-top: 25px; display: flex; gap: 10px; }
        .btn {
            flex: 1;
            padding: 10px;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
            text-align: center;
        }
        .btn-primary { background-color: var(--primary); color: white; }
        .btn-secondary { background-color: transparent; color: #64748b; border: 1px solid var(--border); }
    </style>
</head>
<body>

<div class="container">
    <span class="badge">✓ Registrado Exitosamente</span>

    <!-- Muestra la imagen real ya subida al servidor en la carpeta /uploads -->
    <img class="juego-img" src="${pageContext.request.contextPath}/uploads/${juego.imagenNombre}" alt="Portada">

    <div class="info-row"><strong>Código SKU:</strong> <span>${juego.codigoSku}</span></div>
    <div class="info-row"><strong>Título:</strong> <span>${juego.titulo}</span></div>
    <div class="info-row"><strong>Género:</strong> <span>${juego.genero}</span></div>
    <div class="info-row"><strong>Precio:</strong> <span>$${juego.precio}</span></div>
    <div class="info-row"><strong>Stock:</strong> <span>${juego.stock} unidades</span></div>

    <div class="actions">
        <a href="${pageContext.request.contextPath}/VideojuegoServlet" class="btn btn-primary">Ver Catálogo</a>
        <a href="index.jsp" class="btn btn-secondary">Añadir Otro</a>
    </div>
</div>

</body>
</html>
