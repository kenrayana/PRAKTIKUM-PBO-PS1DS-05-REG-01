<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Eksperimen</title>
    </head>
    <body>
        <h2>Edit Eksperimen</h2>
        <%
            String id = "";
            String namaModel = "";
            String algoritma = "";
            String akurasi = "";
            JDBC db = new JDBC();
            if (db.isConnected) {
                id = request.getParameter("id");
                ResultSet rs = db.getData("select * from eksperimen where id = '" + id + "'");
                if (rs != null && rs.next()) {
                    namaModel = rs.getString("nama_model");
                    algoritma = rs.getString("algoritma");
                    akurasi = String.valueOf(rs.getDouble("akurasi"));
                }
                db.disconnect();
            } else {
                out.print("<p>" + db.message + "</p>");
            }
            if (request.getParameter("err") != null) {
                out.print("<p style='color:red'>Akurasi harus berupa angka antara 0 sampai 100.</p>");
            }
        %>
        <form method="post" action="EksperimenServlet?m=upd&id=<%=id%>">
            Nama Model: <input type="text" name="nama_model" value="<%=namaModel%>" maxlength="50" required /><br /><br />
            Algoritma: <input type="text" name="algoritma" value="<%=algoritma%>" maxlength="30" required /><br /><br />
            Akurasi (%): <input type="text" name="akurasi" value="<%=akurasi%>" required /><br /><br />
            <input type="submit" value="Edit" />
        </form>
        <br />
        <a href="daftareksperimen.jsp">&larr; Kembali</a>
    </body>
</html>
