<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Registro de Videojuegos</title>
    <style>
        :root {
            --primary: #6366f1;
            --primary-hover: #4f46e5;
            --bg: #f8fafc;
            --card: #ffffff;
            --text: #1e293b;
            --border: #e2e8f0;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--bg);
            color: var(--text);
            margin: 0;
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
            max-width: 500px;
        }
        h2 { margin-top: 0; color: #0f172a; text-align: center; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 6px; font-weight: 600; font-size: 14px; }
        input[type="text"], input[type="number"], input[type="file"] {
            width: 100%;
            padding: 10px;
            border: 1px solid var(--border);
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 14px;
        }
        input:focus { outline: 2px solid var(--primary); }
        .preview-container {
            margin-top: 10px;
            text-align: center;
            display: none;
        }
        .preview-container img {
            max-width: 100%;
            max-height: 200px;
            border-radius: 6px;
            border: 1px solid var(--border);
        }
        .btn-submit {
            background-color: var(--primary);
            color: white;
            border: none;
            padding: 12px;
            width: 100%;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.2s;
        }
        .btn-submit:hover { background-color: var(--primary-hover); }
        .btn-nav {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: var(--primary);
            text-decoration: none;
            font-size: 14px;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Registrar Videojuego para</h2>
    <form action="${pageContext.request.contextPath}/VideojuegoServlet" method="post" enctype="multipart/form-data">
        <div class="form-group">
            <label for="titulo">Título del Videojuego:</label>
            <input type="text" id="titulo" name="titulo" required>
        </div>

        <div class="form-group">
            <label for="genero">Género:</label>
            <input type="text" id="genero" name="genero" required>
        </div>

        <div class="form-group">
            <label for="precio">Precio ($):</label>
            <input type="number" id="precio" name="precio" step="0.01" min="0.01" required>
        </div>

        <div class="form-group">
            <label for="stock">Stock disponible:</label>
            <input type="number" id="stock" name="stock" min="0" required>
        </div>

        <div class="form-group">
            <label for="imagen">Portada del Juego:</label>
            <!-- Evento onchange para disparar la previsualización -->
            <input type="file" id="imagen" name="imagen" accept="image/*" onchange="previewImage(event)" required>

            <div class="preview-container" id="previewBox">
                <p style="font-size: 12px; color: #64748b; margin-bottom: 5px;">Vista previa:</p>
                <img id="imgPreview" src="#" alt="Previsualización">
            </div>
        </div>

        <button type="submit" class="btn-submit">Guardar Videojuego</button>
    </form>

    <a class="btn-nav" href="${pageContext.request.contextPath}/VideojuegoServlet">Ver Catálogo Completo</a>
</div>

<script>
    // Función JavaScript para leer el archivo local y generar la vista previa
    function previewImage(event) {
        const input = event.target;
        const previewBox = document.getElementById('previewBox');
        const imgPreview = document.getElementById('imgPreview');

        if (input.files && input.files[0]) {
            const reader = new FileReader();

            reader.onload = function(e) {
                imgPreview.src = e.target.result;
                previewBox.style.display = 'block';
            }

            reader.readAsDataURL(input.files[0]);
        } else {
            previewBox.style.display = 'none';
        }
    }
</script>

</body>
</html>
