<%-- 
    Document   : daftareksperimen
    Created on : 14 Dec 2026, 19.20.51
    Author     : kenra
--%>

<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Daftar Eksperimen</title>
    </head>
    <body>
        <h2>Daftar Eksperimen</h2>
        <%
            JDBC db = new JDBC();
            if (db.isConnected) {
                // Ringkasan statistik dihitung lewat query SQL
                ResultSet st = db.getData("select count(*) as total, avg(akurasi) as rata, max(akurasi) as tertinggi from eksperimen");
                if (st != null && st.next()) {
                    out.print("<p>Jumlah total eksperimen: <b>" + st.getInt("total") + "</b><br />");
                    out.print("Rata-rata akurasi: <b>" + String.format("%.2f", st.getDouble("rata")) + "%</b><br />");
                    out.print("Akurasi tertinggi: <b>" + st.getDouble("tertinggi") + "%</b></p>");
                }
                db.disconnect();
            }
        %>
        <p><a href="tambaheksperimen.jsp">+ Tambah Eksperimen</a></p>

        <table border="1" cellpadding="6" cellspacing="0">
            <tr>
                <th>ID</th>
                <th>Nama Model</th>
                <th>Algoritma</th>
                <th>Akurasi (%)</th>
                <th>Status</th>
                <th>Aksi</th>
            </tr>
            <%
                JDBC db2 = new JDBC();
                if (db2.isConnected) {
                    ResultSet rs = db2.getData("select * from eksperimen");
                    while (rs != null && rs.next()) {
                        int id = rs.getInt("id");
                        double akurasi = rs.getDouble("akurasi");
                        String status = akurasi >= 80 ? "Baik" : "Perlu Ditingkatkan";
                        out.print("<tr>");
                        out.print("<td>" + id + "</td>");
                        out.print("<td>" + rs.getString("nama_model") + "</td>");
                        out.print("<td>" + rs.getString("algoritma") + "</td>");
                        out.print("<td>" + akurasi + "</td>");
                        out.print("<td>" + status + "</td>");
                        out.print("<td><a href='editeksperimen.jsp?id=" + id + "'>Update</a></td>");
                        out.print("</tr>");
                    }
                    db2.disconnect();
                } else {
                    out.print("<tr><td colspan='6'>" + db2.message + "</td></tr>");
                }
            %>
        </table>
    </body>
</html>

