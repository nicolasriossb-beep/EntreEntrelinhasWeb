/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.ResultSet;
import java.sql.Statement;

import model.Usuario;
import util.Conexao;

/**
 *
 * @author Ryzen7RTX3050
 */
public class UsuarioDAO {
    public void cadastrar(Usuario usuario) throws SQLException {

        Connection conn = Conexao.conectar();

        String sql = """
            INSERT INTO usuarios
            (USU_STR_NOMEUSUARIO,
             USU_STR_NOMECOMPLETO,
             USU_STR_EMAIL,
             USU_STR_SENHA,
             USU_DTA_CADASTRO)
            VALUES (?, ?, ?, ?, ?)
            """;

        PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

        stmt.setString(1, usuario.getNomeUsuario());
        stmt.setString(2, usuario.getNomeCompleto());
        stmt.setString(3, usuario.getEmail());
        stmt.setString(4, usuario.getSenha());
        stmt.setObject(5, usuario.getDataCadastro());

        int linhasAfetadas = stmt.executeUpdate();

        if (linhasAfetadas > 0) {
            try (ResultSet rs = stmt.getGeneratedKeys()) {
                if (rs.next()) {
                    usuario.setId(rs.getInt("USU_INT_ID"));
                }
            }
        }

        stmt.close();
        conn.close();
    }

    public Usuario autenticar(String email, String senha) throws Exception {

        Connection conn = Conexao.conectar();

        String sql = """
            SELECT *
            FROM usuarios
            WHERE USU_STR_EMAIL = ?
            AND USU_STR_SENHA = ?
            """;

        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setString(1, email);
        ps.setString(2, senha);

        ResultSet rs = ps.executeQuery();

        Usuario usuario = null;

        if (rs.next()) {

            usuario = new Usuario();

            usuario.setId(rs.getInt("USU_INT_ID"));
            usuario.setNomeUsuario(rs.getString("USU_STR_NOMEUSUARIO"));
            usuario.setAvatar(rs.getString("USU_STR_AVATAR"));
            usuario.setNomeCompleto(rs.getString("USU_STR_NOMECOMPLETO"));
            usuario.setEmail(rs.getString("USU_STR_EMAIL"));
            usuario.setSenha(rs.getString("USU_STR_SENHA"));
            usuario.setDataCadastro(
                    rs.getTimestamp("USU_DTA_CADASTRO").toLocalDateTime()
                    );

        }

        rs.close();
        ps.close();
        conn.close();

        return usuario;
    }


    public static Usuario buscarUsuario(String email) throws Exception {

        Connection conn = Conexao.conectar();

        String sql = """
            SELECT *
            FROM usuarios
            WHERE USU_STR_EMAIL = ?
            """;

        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setString(1, email);

        ResultSet rs = ps.executeQuery();

        Usuario usuario = null;

        if (rs.next()) {
            usuario = new Usuario();
            usuario.setId(rs.getInt("USU_INT_ID"));
            usuario.setNomeUsuario(rs.getString("USU_STR_NOMEUSUARIO"));
            usuario.setAvatar(rs.getString("USU_STR_AVATAR"));
            usuario.setNomeCompleto(rs.getString("USU_STR_NOMECOMPLETO"));
            usuario.setEmail(rs.getString("USU_STR_EMAIL"));
            usuario.setSenha(rs.getString("USU_STR_SENHA"));
            usuario.setDataCadastro(rs.getTimestamp("USU_DTA_CADASTRO").toLocalDateTime());
        }

        rs.close();
        ps.close();
        conn.close();

        return usuario;
    }

    public void atualizarAvatar(int usuarioId, String avatar)
            throws SQLException {

        String sql = """
        UPDATE usuarios
        SET usu_str_avatar = ?
        WHERE usu_int_id = ?
        """;

        try (Connection conn = Conexao.conectar(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, avatar);
            ps.setInt(2, usuarioId);

            ps.executeUpdate();
        }
    }

    public static boolean emailExiste(String email) throws SQLException {
        Connection conn = Conexao.conectar();

        String sql = """
            select exists (select 1 from usuarios where usu_str_email=?);
            """;
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, email);


        boolean existe = false;
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            existe = rs.getBoolean("exists");
        }

        rs.close();
        ps.close();
        conn.close();

        return existe;
    }

    public static boolean atualizarSenha(Usuario usuario, String novaSenha) throws SQLException {
        Connection conn = Conexao.conectar();

        String sql = """
            UPDATE usuarios 
            SET usu_str_senha = ?
            WHERE usu_int_id = ?;
            """;
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, novaSenha);
        ps.setInt(2, usuario.getId());

        boolean atualizou = ps.executeUpdate() > 0;
        if (atualizou) {
            usuario.setSenha(novaSenha);
        }

        ps.close();
        conn.close();

        return atualizou;
    }

    public static void excluirConta(int usuarioId) throws SQLException{
        Connection conn = Conexao.conectar();
        String sql = """
            SELECT excluir_usuario(?);
        """;
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, usuarioId);

        ps.execute();

        ps.close();
        conn.close();
    }
}
