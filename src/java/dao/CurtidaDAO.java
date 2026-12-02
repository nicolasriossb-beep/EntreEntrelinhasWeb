/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;
import java.util.List;
import java.util.ArrayList;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.ResultSet;

import model.Usuario;
import util.Conexao;

public class CurtidaDAO {
    public static boolean curtiu(int usuarioId, int capituloId) throws SQLException {
        Connection conn = Conexao.conectar();

        String sql = """
            select curtiu(?, ?);
            """;
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, usuarioId);
        ps.setInt(2, capituloId);


        boolean curtiu = false;
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            curtiu = rs.getBoolean("curtiu");
        }

        rs.close();
        ps.close();
        conn.close();

        return curtiu;
    }

    public static void adicionarCurtida(int usuarioId, int capituloId) throws SQLException {
        Connection conn = Conexao.conectar();

        String sql = """
            insert into curtidas(usu_int_id, cap_int_id) values(?, ?);
            """;
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, usuarioId);
        ps.setInt(2, capituloId);

        ps.execute();

        ps.close();
        conn.close();
    }

    public static void removerCurtida(int usuarioId, int capituloId) throws SQLException {
        Connection conn = Conexao.conectar();

        String sql = """
            delete from curtidas where usu_int_id = ? and cap_int_id = ?;
            """;
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, usuarioId);
        ps.setInt(2, capituloId);

        ps.execute();

        ps.close();
        conn.close();
    }

    public static List<String> listarNomesPorCapitulo(int capituloId) throws SQLException {
        Connection conn = Conexao.conectar();

        String sql = """
            select usu_str_nomeusuario
            from curtidas join usuarios on curtidas.usu_int_id = usuarios.usu_int_id
            where cap_int_id = ?;
            """;
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, capituloId);


        List<String> nomes = new ArrayList<>();
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            nomes.add(rs.getString("usu_str_nomeusuario"));
        }

        rs.close();
        ps.close();
        conn.close();

        return nomes;
    }
}
