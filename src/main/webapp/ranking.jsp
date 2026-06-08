<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="com.cinedivertido.conexion.ConexionDB" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Ranking - CineDivertido</title>
    <%-- Bootstrap 5 para la estructura --%>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { 
            background-color: #0f172a; 
            color: white; 
            font-family: 'Comic Sans MS', sans-serif; 
            padding-top: 40px;
            padding-bottom: 50px;
        }
        .ranking-container {
            max-width: 750px;
            margin: 0 auto;
        }
        /* Estilo de tarjeta de cartelera de cine */
        .card-ranking {
            background-color: #1e293b;
            border: 4px solid #eab308;
            border-radius: 25px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.6);
            overflow: hidden;
        }
        .card-ranking-header {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            color: white;
            font-size: 1.8rem;
            font-weight: bold;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.6);
            padding: 20px;
            border-bottom: 4px solid #eab308;
        }
        /* Estilos personalizados para la tabla */
        .table-cine {
            color: white !important;
            margin-bottom: 0;
        }
        .table-cine th {
            background-color: #0f172a !important;
            color: #eab308 !important;
            border-color: #334155;
            font-size: 1.2rem;
            padding: 15px;
        }
        .table-cine td {
            border-color: #334155;
            background-color: #1e293b !important;
            color: white !important;
            font-size: 1.1rem;
            padding: 15px;
        }
        /* Resaltado especial para el Ganador de la medalla de oro */
        .fila-oro {
            background-color: rgba(234, 179, 8, 0.15) !important;
            font-weight: bold;
        }
        .fila-oro td {
            color: #eab308 !important;
        }
        .btn-cine {
            background-color: #ef4444;
            color: white;
            border: none;
            border-radius: 25px;
            font-weight: bold;
            padding: 12px 30px;
            font-size: 1.1rem;
            transition: 0.3s;
            text-decoration: none;
            display: inline-block;
            box-shadow: 0 4px 10px rgba(0,0,0,0.3);
        }
        .btn-cine:hover {
            background-color: #dc2626;
            color: white;
            transform: scale(1.05);
        }
    </style>
</head>
<body>

<div class="container ranking-container text-center">

    <h1 class="display-5 text-warning fw-bold mb-4" style="text-shadow: 2px 2px #000;">🏆 Cuadro de Honor 🏆</h1>
    <p class="text-white-50 mb-4" style="font-size: 1.2rem;">¡Los mejores puntajes de las proyecciones en vivo!</p>

    <div class="card card-ranking mb-5">
        <div class="card-ranking-header">
            🎬 Top 10 Mejores Cinéfilos
        </div>
        <div class="table-responsive">
            <table class="table table-cine align-middle">
                <thead>
                    <tr>
                        <th class="text-center" style="width: 15%;">Puesto</th>
                        <th style="width: 45%;">Estudiante</th>
                        <th style="width: 25%;">Juego</th>
                        <th class="text-center" style="width: 15%;">Estrellas</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        Connection conn = null;
                        Statement st = null;
                        ResultSet rs = null;
                        int puesto = 1;
                        
                        try {
                            conn = ConexionDB.obtenerConexion();
                            st = conn.createStatement();
                            
                            // INNER JOIN para cruzar el nombre del usuario con sus estrellas acumuladas
                            String query = "SELECT u.nombre, p.juego, p.puntos FROM puntuaciones p " +
                                           "INNER JOIN usuarios u ON p.usuario_id = u.id " +
                                           "ORDER BY p.puntos DESC LIMIT 10";
                            rs = st.executeQuery(query);
                            
                            while(rs.next()) {
                                String claseFila = (puesto == 1) ? "class='fila-oro'" : "";
                    %>
                    <tr <%= claseFila %>>
                        <td class="text-center">
                            <%= (puesto == 1) ? "🥇" : (puesto == 2) ? "🥈" : (puesto == 3) ? "🥉" : puesto %>
                        </td>
                        <td><%= rs.getString("nombre") %></td>
                        <td><span class="badge bg-secondary px-2 py-1"><%= rs.getString("juego") %></span></td>
                        <td class="text-center fw-bold text-warning"><%= rs.getInt("puntos") %> ⭐</td>
                    </tr>
                    <%
                                puesto++;
                            }
                            
                            if (puesto == 1) {
                    %>
                    <tr>
                        <td colspan="4" class="text-center text-white-50 py-4">
                            🍿 ¡La cartelera está vacía! Juega una partida para inaugurar el ranking.
                        </td>
                    </tr>
                    <%
                            }
                        } catch(Exception e) {
                            e.printStackTrace();
                    %>
                    <tr>
                        <td colspan="4" class="text-center text-danger py-4">
                            ❌ Error al cargar las puntuaciones de PostgreSQL.
                        </td>
                    </tr>
                    <%
                        } finally {
                            if (rs != null) try { rs.close(); } catch(Exception e){}
                            if (st != null) try { st.close(); } catch(Exception e){}
                            if (conn != null) try { conn.close(); } catch(Exception e){}
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>

    <a href="menu.jsp" class="btn-cine">🍿 Volver al Menú Principal</a>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>