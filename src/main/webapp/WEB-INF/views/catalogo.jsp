<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
  <title>Catálogo de Videojuegos</title>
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
      font-family: 'Segoe UI', sans-serif;
      background-color: var(--bg);
      color: var(--text);
      margin: 0;
      padding: 40px;
    }
    .wrapper {
      max-width: 1000px;
      margin: 0 auto;
      background: var(--card);
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1);
    }
    .header-box {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 25px;
      border-bottom: 2px solid var(--border);
      padding-bottom: 15px;
    }
    h2 { margin: 0; color: #0f172a; }
    .btn-add {
      background-color: var(--primary);
      color: white;
      text-decoration: none;
      padding: 10px 18px;
      border-radius: 6px;
      font-weight: bold;
      font-size: 14px;
      transition: background 0.2s;
    }
    .btn-add:hover { background-color: var(--primary-hover); }

    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 10px;
    }
    th {
      background-color: #f1f5f9;
      color: #475569;
      font-weight: 600;
      text-align: left;
      padding: 14px;
      font-size: 14px;
      border-bottom: 2px solid var(--border);
    }
    td {
      padding: 14px;
      border-bottom: 1px solid var(--border);
      font-size: 14px;
      color: #334155;
      vertical-align: middle;
    }
    tr:hover { background-color: #f8fafc; }

    .thumb-img {
      width: 50px;
      height: 50px;
      object-fit: cover;
      border-radius: 6px;
      border: 1px solid var(--border);
      display: block;
    }
    .sku-badge {
      background-color: #f1f5f9;
      padding: 4px 8px;
      border-radius: 4px;
      font-family: monospace;
      font-weight: bold;
      color: #0f172a;
    }
    .empty-message {
      text-align: center;
      padding: 40px;
      color: #64748b;
      font-size: 16px;
    }
  </style>
</head>
<body>

<div class="wrapper">
  <div class="header-box">
    <h2>Catálogo de Videojuegos</h2>
    <a href="index.jsp" class="btn-add">+ Registrar Nuevo</a>
  </div>

  <c:if test="${empty listaJuegos}">
    <div class="empty-message">
      <p>No hay ningún videojuego registrado en el catálogo actualmente.</p>
    </div>
  </c:if>

  <c:if test="${not empty listaJuegos}">
    <table>
      <thead>
      <tr>
        <th>Imagen</th>
        <th>SKU</th>
        <th>Título</th>
        <th>Género</th>
        <th>Precio</th>
        <th>Stock</th>
      </tr>
      </thead>
      <tbody>
      <c:forEach var="item" items="${listaJuegos}">
        <tr>
          <td>
            <img class="thumb-img" src="${pageContext.request.contextPath}/uploads/${item.imagenNombre}" alt="Portada">
          </td>
          <td><span class="sku-badge">${item.codigoSku}</span></td>
          <td><strong>${item.titulo}</strong></td>
          <td>${item.genero}</td>
          <td>$${item.precio}</td>
          <td>${item.stock} uds.</td>
        </tr>
      </c:forEach>
      </tbody>
    </table>
  </c:if>
</div>

</body>
</html>
