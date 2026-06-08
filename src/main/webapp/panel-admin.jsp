<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%-- Conexión corregida al paquete de CineDivertido --%>
<%@ page import="com.cinedivertido.conexion.ConexionDB" %>
<%
    // CONTROL DE SEGURIDAD ESTRICTO: Solo rol 'admin'
    String usuarioActual = (String) session.getAttribute("usuario");
    String rolActual = (String) session.getAttribute("rol");
    
    if (!"admin".equals(rolActual)) {
        response.sendRedirect("menu.jsp");
        return;
    }

    Connection conexion = null;
    PreparedStatement psUsuarios = null;
    ResultSet rsUsuarios = null;

    try {
        conexion = ConexionDB.obtenerConexion();
        
        // Consultar los estudiantes y administradores registrados en BD_CINE
        String sqlUsuarios = "SELECT id, nombre, usuario, rol FROM usuarios ORDER BY id ASC";
        psUsuarios = conexion.prepareStatement(sqlUsuarios);
        rsUsuarios = psUsuarios.executeQuery();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Panel del Director - CineDivertido</title>
    <%-- Bootstrap 5 para la estructura --%>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { 
            background-color: #0f172a; 
            color: white; 
            font-family: 'Comic Sans MS', sans-serif; 
            padding-bottom: 50px;
        }
        /* Personalización de la barra de navegación al estilo CineDivertido */
        .navbar-cine {
            background-color: #1e293b;
            border-bottom: 4px solid #ef4444;
            box-shadow: 0 4px 15px rgba(0,0,0,0.5);
        }
        .title-panel {
            color: #eab308;
            text-shadow: 2px 2px #000;
            font-weight: bold;
        }
        /* Tarjetas estilo cartelera infantil */
        .card-cine {
            background-color: #1e293b;
            border: 3px solid #ef4444;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.4);
            color: white;
            margin-bottom: 25px;
        }
        .card-cine-header {
            background-color: #ef4444;
            color: white;
            font-weight: bold;
            font-size: 1.2rem;
            border-top-left-radius: 16px !important;
            border-top-right-radius: 16px !important;
            border-bottom: none;
            padding: 15px;
        }
        /* Campos de texto oscuros adaptados */
        .form-control-cine {
            background-color: #0f172a;
            color: white;
            border: 2px solid #334155;
            border-radius: 12px;
        }
        .form-control-cine:focus {
            background-color: #0f172a;
            color: white;
            border-color: #eab308;
            box-shadow: none;
        }
        /* Botones redondeados infantiles */
        .btn-cine {
            border-radius: 25px;
            font-weight: bold;
            padding: 10px 20px;
            transition: 0.3s;
        }
        .btn-cine:hover {
            transform: scale(1.03);
        }
        .btn-guardar {
            background-color: #eab308;
            color: #0f172a;
            border: none;
        }
        .btn-guardar:hover {
            background-color: #ca8a04;
            color: #0f172a;
        }
        /* Estilos de la tabla de usuarios */
        .table-cine {
            color: white !important;
            background-color: #1e293b;
        }
        .table-cine th {
            background-color: #0f172a !important;
            color: #eab308 !important;
            border-color: #334155;
        }
        .table-cine td {
            border-color: #334155;
            background-color: #1e293b !important;
            color: white !important;
        }
        /* Badges de Roles */
        .badge-admin {
            background-color: #7f1d1d;
            color: #f87171;
            border: 1px solid #ef4444;
        }
        .badge-user {
            background-color: #064e3b;
            color: #34d399;
            border: 1px solid #10b981;
        }
    </style>
</head>
<body>

<%-- BARRA DE NAVEGACIÓN ESTILIZADA --%>
<nav class="navbar navbar-expand-lg navbar-cine p-3 mb-4">
    <div class="container-fluid">
        <span class="navbar-brand h1 mb-0 title-panel">🎬 Centro de Control - Sala de Proyecciones</span>
        <div class="d-flex align-items-center">
            <span class="me-3 text-white-50">🍿 Director: <b><%= usuarioActual %></b></span>
            <a href="menu.jsp" class="btn btn-outline-warning btn-cine btn-sm">⬅️ Volver al Menú</a>
        </div>
    </div>
</nav>

<div class="container">
    
    <%-- ALERTAS OPERACIONALES --%>
    <% if("ok".equals(request.getParameter("accion"))) { %>
        <div class="alert alert-success alert-dismissible fade show border-0 text-white bg-success shadow mb-4" role="alert" style="border-radius: 15px;">
            🎉 <b>¡Acción de película!</b> Los cambios se guardaron perfectamente en la base de datos local.
            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    <% } %>

    <%-- NUEVA DISTRIBUCIÓN: Formulario arriba completo y tabla abajo espaciosa --%>
    <div class="row">
        
        <%-- SECCIÓN 1: FORMULARIO DE GESTIÓN --%>
        <div class="col-12 col-lg-4">
            <div class="card card-cine shadow">
                <div class="card-header card-cine-header">
                    🎟️ Editor de Credenciales
                </div>
                <div class="card-body p-4">
                    <form action="accionesAdmin.jsp" method="POST">
                        
                        <div class="mb-3">
                            <label class="form-label text-warning small fw-bold">ID Butaca (Solo para Modificar):</label>
                            <input type="number" class="form-control form-control-cine" name="id" placeholder="Vacío = Nuevo Espectador">
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">⭐ Nombre Real:</label>
                            <input type="text" class="form-control form-control-cine" name="nombre" required placeholder="Ej: Pedrito Armendáriz">
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">👤 Nombre de Usuario:</label>
                            <input type="text" class="form-control form-control-cine" name="usuario" required placeholder="Ej: pedrito12">
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">🔑 Contraseña de Acceso:</label>
                            <input type="password" class="form-control form-control-cine" name="clave" placeholder="Crear o cambiar clave">
                            <div class="form-text text-white-50 small">Si vas a modificar y lo dejas vacío, conservará su clave actual.</div>
                        </div>
                        
                        <div class="mb-4">
                            <label class="form-label fw-bold">🎬 Rol en la Sala:</label>
                            <select class="form-select form-control-cine" name="role">
                                <option value="user">USER (Estudiante / Niño)</option>
                                <option value="admin">ADMIN (Profesor / Director)</option>
                            </select>
                        </div>
                        
                        <div class="d-grid">
                            <button type="submit" name="operacion" value="guardar" class="btn btn-cine btn-guardar text-dark font-weight-bold">
                                💾 Registrar / Actualizar Datos
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <%-- SECCIÓN 2: TABLA DE USUARIOS REGISTRADOS --%>
        <div class="col-12 col-lg-8">
            <div class="card card-cine shadow">
                <div class="card-header card-cine-header" style="background-color: #0284c7; border-color: #0284c7;">
                    👥 Lista de Espectadores en el Sistema
                </div>
                <div class="card-body p-0 table-responsive">
                    <table class="table table-cine align-middle mb-0">
                        <thead>
                            <tr>
                                <th class="text-center">ID</th>
                                <th>Nombre Completo</th>
                                <th>Usuario</th>
                                <th>Rol del Sistema</th>
                                <th class="text-center">Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% while(rsUsuarios.next()) { %>
                            <tr>
                                <td class="text-center fw-bold text-warning"><%= rsUsuarios.getInt("id") %></td>
                                <td><%= rsUsuarios.getString("nombre") %></td>
                                <td><code><%= rsUsuarios.getString("usuario") %></code></td>
                                <td>
                                    <% if("admin".equals(rsUsuarios.getString("rol"))) { %>
                                        <span class="badge badge-admin px-3 py-2 rounded-pill">DIRECTOR (ADMIN)</span>
                                    <% } else { %>
                                        <span class="badge badge-user px-3 py-2 rounded-pill">ESPECTADOR (USER)</span>
                                    <% } %>
                                </td>
                                <td class="text-center">
                                    <a href="accionesAdmin.jsp?operacion=eliminar&id=<%= rsUsuarios.getInt("id") %>" 
                                       class="btn btn-danger btn-sm btn-cine" 
                                       onclick="return confirm('¿Estás seguro de que deseas retirar este pase de cine del sistema?')">
                                        ❌ Quitar
                                    </a>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
                <div class="card-footer bg-dark border-0 p-3" style="border-bottom-left-radius: 16px; border-bottom-right-radius: 16px;">
                    <div class="text-white-50 small mb-0">
                        💡 <b>Tip de Proyección:</b> Si quieres actualizar un registro, ingresa el ID de su fila en la caja correspondiente del panel izquierdo, ingresa los datos corregidos y presiona Guardar.
                    </div>
                </div>
            </div>
        </div>

    </div>
</div>

<%-- Bootstrap Bundle con Popper --%>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        // Cierre preventivo de fugas de datos
        try { if (rsUsuarios != null) rsUsuarios.close(); } catch(Exception e){}
        try { if (psUsuarios != null) psUsuarios.close(); } catch(Exception e){}
        try { if (conexion != null) conexion.close(); } catch(Exception e){}
    }
%>