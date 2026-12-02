package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.net.URI;
import java.net.http.*;

import dao.UsuarioDAO;
import model.Usuario;
import util.Config;
import util.Resend;

import java.nio.file.Files;
import java.nio.file.Path;

@WebServlet("/RecuperarSenhaServlet")
public class RecuperarSenhaServlet extends HttpServlet {

    @Override
    protected void doPost(
        HttpServletRequest request,
        HttpServletResponse response
    ) throws ServletException, IOException {

        try {

            String email = request.getParameter("email");

            Usuario usuario = UsuarioDAO.buscarUsuario(email);

            if (usuario != null) {
                String nome = usuario.getNomeCompleto();
                String senha = usuario.getSenha();
                String corpoEmail = """
                    {
                        "to": "%s",
                        "template": {
                            "id": "esqueci-minha-senha",
                            "variables": {
                                "nome": "%s",
                                "senha": "%s"
                            }
                        }
                    }
                    """.formatted(email, nome, senha);
                HttpResponse<String> httpRequest = Resend.enviarEmail(corpoEmail);
                if (httpRequest.statusCode() == 200) {
                    String pagina = "/pages/esqueci-minha-senha-sucesso.html";
                    response.sendRedirect(request.getContextPath() + pagina);
                } else {
                    String pagina = "/pages/esqueci-minha-senha-erro.html";
                    response.sendRedirect(request.getContextPath() + pagina);
                }
            } else {
                String pagina = "/pages/esqueci-minha-senha-invalido.html";
                response.sendRedirect(request.getContextPath() + pagina);
            }
        } catch (Exception e) {

            throw new ServletException(e);

        }

    }
}
