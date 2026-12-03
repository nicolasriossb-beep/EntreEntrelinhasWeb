/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dao.CapituloDAO;
import dao.ProjetoDAO;
import dao.CurtidaDAO;
import java.io.IOException;
import model.Capitulo;
import model.Projeto;
import model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

@WebServlet("/LerCapituloServlet")
public class LerCapituloServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Usuario usuario = (Usuario) request.getSession()
                .getAttribute("usuario");

        if (usuario == null) {
            response.sendRedirect(request.getContextPath()
                    + "/pages/logins.html");
            return;
        }

        try {
            int projetoId = Integer.parseInt(
                    request.getParameter("projetoId"));
            int capituloId = Integer.parseInt(
                    request.getParameter("capituloId"));

            Capitulo capitulo = new CapituloDAO()
                    .buscarPorId(capituloId, projetoId);

            Projeto projeto = new ProjetoDAO()
                .buscarPorId(projetoId);

            if (capitulo == null || projeto == null) {
                response.sendError(
                        HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            request.setAttribute("capitulo", capitulo);
            request.setAttribute("projeto", projeto);

            int usuarioId = usuario.getId();
            boolean curtiu = CurtidaDAO.curtiu(usuarioId, capituloId);
            request.setAttribute("curtiu", curtiu);

            List<String> nomesUsuariosQueCurtiram = CurtidaDAO.listarNomesPorCapitulo(capituloId);
            request.setAttribute("nomesUsuariosQueCurtiram", nomesUsuariosQueCurtiram);

            request.getRequestDispatcher(
                    "/pages/leitura-capitulo.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST);
        } catch (java.sql.SQLException e) {
            throw new ServletException(e);
        }
    }
}
