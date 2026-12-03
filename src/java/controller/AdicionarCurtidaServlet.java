package controller;

import dao.CurtidaDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import model.Usuario;

@WebServlet("/AdicionarCurtidaServlet")
public class AdicionarCurtidaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Usuario usuario = session == null ? null
                : (Usuario) session.getAttribute("usuario");

        if (usuario == null) {
            response.sendRedirect(request.getContextPath() + "/pages/logins.html");
            return;
        }

        try {
            int usuarioId = usuario.getId();
            int capituloId = Integer.parseInt(request.getParameter("capituloId"));
            int projetoId = Integer.parseInt(request.getParameter("projetoId"));


            CurtidaDAO.adicionarCurtida(usuarioId, capituloId);

            response.sendRedirect(request.getContextPath()
                + "/LerCapituloServlet?projetoId=" + projetoId + "&capituloId=" + capituloId
            );

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
