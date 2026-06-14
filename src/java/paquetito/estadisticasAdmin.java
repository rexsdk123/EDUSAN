package paquetito;

import java.sql.Connection;
import java.sql.DriverManager;
import java.util.ArrayList;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class estadisticasAdmin {

    public int totalRentas() {
        try {

            Connection con = conexionBase.conectar();

            String sql = "SELECT COUNT(*) total FROM renta";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt("total");
            }

        } catch (Exception e) {
            System.out.println(e);
        }

        return 0;
    }

    public int totalClientes() {
        try {

            Connection con = conexionBase.conectar();

            String sql = "SELECT COUNT(*) total FROM cliente";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt("total");
            }

        } catch (Exception e) {
            System.out.println(e);
        }

        return 0;
    }

    public int totalProductos() {

        try {

            Connection con = conexionBase.conectar();

            String sql = "SELECT COUNT(*) total FROM producto";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt("total");
            }

        } catch (Exception e) {
            System.out.println(e);
        }

        return 0;
    }

    public float ingresosTotales() {

        try {

            Connection con = conexionBase.conectar();

            String sql
                    = """
        SELECT SUM(producto.precio) total
        FROM renta
        INNER JOIN producto
        ON producto.id_producto = renta.id_producto
        """;

            PreparedStatement ps
                    = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                return rs.getFloat("total");

            }

        } catch (Exception e) {

            System.out.println(e);

        }

        return 0;
    }

    public String metodoMasUsado() {

        try {

            Connection con = conexionBase.conectar();

            String sql
                    = """
        SELECT metodo_pago,
        COUNT(*) total

        FROM pago

        GROUP BY metodo_pago

        ORDER BY total DESC

        LIMIT 1
        """;

            PreparedStatement ps
                    = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                return rs.getString("metodo_pago");

            }

        } catch (Exception e) {

            System.out.println(e);

        }

        return "Sin datos";
    }

    public String productoMasRentado() {

        try {

            Connection con = conexionBase.conectar();

            String sql
                    = """
        SELECT nombreProd,
               COUNT(*) total
        FROM renta
        INNER JOIN producto
        ON producto.id_producto = renta.id_producto
        GROUP BY nombreProd
        ORDER BY total DESC
        LIMIT 1
        """;

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                return rs.getString("nombreProd");

            }

        } catch (Exception e) {

            System.out.println("Error productoMasRentado: " + e);

        }

        return "Sin datos";
    }

    public String clienteMasFrecuente() {

        try {

            Connection con = conexionBase.conectar();

            String sql
                    = """
        SELECT usuario,
               COUNT(*) total
        FROM renta
        GROUP BY usuario
        ORDER BY total DESC
        LIMIT 1
        """;

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                return rs.getString("usuario");

            }

        } catch (Exception e) {

            System.out.println("Error clienteMasFrecuente: " + e);

        }

        return "Sin datos";
    }

    public int rentasActivasSemana() {

        try {

            Connection con = conexionBase.conectar();

            String sql
                    = """
    SELECT COUNT(*) total
    FROM renta
    INNER JOIN fecha
    ON fecha.id_fecha = renta.id_fecha
    WHERE estado='Activo'
    AND YEARWEEK(fecha_inicio,1)=YEARWEEK(CURDATE(),1)
    """;

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                return rs.getInt("total");

            }

        } catch (Exception e) {

            System.out.println("Error rentasActivasSemana: " + e);

        }

        return 0;

    }
    
      public int rentasActivasTotalSemanal() {

        try {

            Connection con = conexionBase.conectar();

            String sql
                    = """
    SELECT COUNT(*) total
    FROM renta
    INNER JOIN fecha
    ON fecha.id_fecha = renta.id_fecha
    AND YEARWEEK(fecha_inicio,1)=YEARWEEK(CURDATE(),1)
    """;

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                return rs.getInt("total");

            }

        } catch (Exception e) {

            System.out.println("Error rentasActivasSemana: " + e);

        }

        return 0;

    }

       public int rentasActivas() {

        try {

            Connection con = conexionBase.conectar();

            String sql
                    = """
    SELECT COUNT(*) total
    FROM renta
    INNER JOIN fecha
    ON fecha.id_fecha = renta.id_fecha
    WHERE estado='Activo'
    """;

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                return rs.getInt("total");

            }

        } catch (Exception e) {

            System.out.println("Error rentasActivas: " + e);

        }

        return 0;

    }
    
    public ArrayList<productoTop> topProductos() {

        ArrayList<productoTop> lista = new ArrayList<>();

        try {

            Connection con = conexionBase.conectar();

            String sql
                    = """
        SELECT nombreProd,
               COUNT(*) total

        FROM renta

        INNER JOIN producto
        ON producto.id_producto=renta.id_producto

        GROUP BY nombreProd

        ORDER BY total DESC

        LIMIT 5
        """;

            PreparedStatement ps
                    = con.prepareStatement(sql);

            ResultSet rs
                    = ps.executeQuery();

            while (rs.next()) {

                productoTop p
                        = new productoTop();

                p.setNombre(
                        rs.getString("nombreProd"));

                p.setTotal(
                        rs.getInt("total"));

                lista.add(p);

            }

        } catch (Exception e) {

            System.out.println(e);

        }

        return lista;
    }
    
    public int totalTarjeta() {

    try {

        Connection con = conexionBase.conectar();

        String sql =
        """
        SELECT COUNT(*) total
        FROM pago
        WHERE metodo_pago='tarjeta'
        """;

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            return rs.getInt("total");
        }

    } catch(Exception e){
        System.out.println(e);
    }

    return 0;
}
    
    public int totalEfectivo() {

    try {

        Connection con = conexionBase.conectar();

        String sql =
        """
        SELECT COUNT(*) total
        FROM pago
        WHERE metodo_pago='efectivo'
        """;

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            return rs.getInt("total");
        }

    } catch(Exception e){
        System.out.println(e);
    }

    return 0;
}

}
