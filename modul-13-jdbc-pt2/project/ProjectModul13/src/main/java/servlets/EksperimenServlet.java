package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EksperimenServlet", urlPatterns = {"/EksperimenServlet"})
public class EksperimenServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String menu = request.getParameter("m");
        String id = request.getParameter("id");
        String namaModel = request.getParameter("nama_model");
        String algoritma = request.getParameter("algoritma");
        String akurasiStr = request.getParameter("akurasi");

        // Validasi: akurasi harus angka 0 - 100
        double akurasi;
        try {
            akurasi = Double.parseDouble(akurasiStr.trim());
            if (akurasi < 0 || akurasi > 100) {
                throw new NumberFormatException("di luar rentang");
            }
        } catch (Exception e) {
            // Tidak valid -> jangan simpan, kembali ke halaman form
            if ("upd".equals(menu)) {
                response.sendRedirect("editeksperimen.jsp?id=" + id + "&err=1");
            } else {
                response.sendRedirect("tambaheksperimen.jsp?err=1");
            }
            return;
        }

        // Escape tanda petik agar query tidak rusak
        namaModel = namaModel.replace("'", "''");
        algoritma = algoritma.replace("'", "''");

        JDBC db = new JDBC();
        if (db.isConnected) {
            if ("upd".equals(menu)) {
                db.runQuery("update eksperimen set nama_model = '" + namaModel
                        + "', algoritma = '" + algoritma
                        + "', akurasi = " + akurasi
                        + " where id = '" + id + "'");
            } else {
                db.runQuery("insert into eksperimen (nama_model, algoritma, akurasi) values ('"
                        + namaModel + "', '" + algoritma + "', " + akurasi + ")");
            }
            db.disconnect();
        }

        response.sendRedirect("daftareksperimen.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}