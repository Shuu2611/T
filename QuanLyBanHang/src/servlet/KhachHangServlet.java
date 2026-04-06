package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import javax.ws.rs.client.*;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.UriBuilder;

import org.glassfish.jersey.client.ClientConfig;

import model.KhachHang;
import model.KhachHangVIP;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/khachhang")
public class KhachHangServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public static String callServiceText(WebTarget target, String service, String op, String... params) {
        WebTarget temp = target.path(service).path(op);
        for (String p : params) {
            temp = temp.path(p);
        }
        System.out.println("Calling URL: " + temp.getUri());
        return temp.request()
                .accept(MediaType.TEXT_PLAIN)
                .get(String.class);
    }

    public static <T> T callServiceObj(WebTarget target, Class<T> clazz, String service, String op, String... params) {
        WebTarget temp = target.path(service).path(op);
        for (String p : params) {
            temp = temp.path(p);
        }
        System.out.println("Calling URL: " + temp.getUri());
        return temp.request()
                .accept(MediaType.APPLICATION_JSON)
                .get(clazz);
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

		Client client = ClientBuilder.newClient(new ClientConfig());
        WebTarget target = client.target(UriBuilder.fromUri("http://localhost:8080/QuanLyBanHang/rest").build());

        String op = request.getParameter("op");
        String message = "";

        if (op != null) {
            if (op.equals("add")) {
                String cccd = request.getParameter("cccd");
                String ten = request.getParameter("ten");
                String dc = request.getParameter("dc");
                message = callServiceText(target, "khachhang", "add", cccd, ten, dc);
            } else if (op.equals("addvip")) {
                String cccd = request.getParameter("cccd");
                String ten = request.getParameter("ten");
                String dc = request.getParameter("dc");
                String giam = request.getParameter("giam");
                try {
                    double g = Double.parseDouble(giam);
                    if(g >= 1) giam = String.valueOf(g / 100.0);
                } catch(Exception e) {}
                message = callServiceText(target, "khachhang", "addnewvip", cccd, ten, dc, giam);
            } else if (op.equals("update")) {
                String cccd = request.getParameter("cccd");
                String ten = request.getParameter("ten");
                String dc = request.getParameter("dc");
                message = callServiceText(target, "khachhang", "update", cccd, ten, dc);
            } else if (op.equals("upgrade")) {
                String cccd = request.getParameter("cccd");
                String giam = request.getParameter("giam");
                try {
                    double g = Double.parseDouble(giam);
                    if(g >= 1) giam = String.valueOf(g / 100.0);
                } catch(Exception e) {}
                message = callServiceText(target, "khachhang", "upgradevip", cccd, giam);
            } else if (op.equals("updatevip")) {
                String cccd = request.getParameter("cccd");
                String ten = request.getParameter("ten");
                String dc = request.getParameter("dc");
                String giam = request.getParameter("giam");
                try {
                    double g = Double.parseDouble(giam);
                    if(g >= 1) giam = String.valueOf(g / 100.0);
                } catch(Exception e) {}
                String ngaytao = request.getParameter("ngaytao");
                message = callServiceText(target, "khachhang", "updatevipext", cccd, ten, dc, giam, ngaytao);
            } else if (op.equals("delete")) {
                String cccd = request.getParameter("cccd");
                message = callServiceText(target, "khachhang", "delete", cccd);
            }
        }

        KhachHang[] dsRaw = callServiceObj(target, KhachHang[].class, "khachhang", "all");
        List<Map<String, Object>> dsKhachHangList = new ArrayList<>();
        if (dsRaw != null) {
            for (KhachHang kh : dsRaw) {
                Map<String, Object> map = new HashMap<>();
                map.put("cccd", kh.getCccd());
                map.put("hten", kh.getHten());
                map.put("dchi", kh.getDchi());
                
                String tleGiam = "";
                String ngayTao = "";
                boolean isVip = false;
                try {
                    KhachHangVIP vip = callServiceObj(target, KhachHangVIP.class, "khachhang", "getvip", kh.getCccd());
                    if (vip != null) {
                        try {
                            double pct = vip.getTleGiam() * 100;
                            tleGiam = String.format("%.0f%%", pct);
                        } catch(Exception ex) {
                            tleGiam = String.valueOf(vip.getTleGiam());
                        }
                        if (vip.getNgayTaoString() != null) ngayTao = vip.getNgayTaoString();
                        isVip = true;
                    }
                } catch (Exception e) {}
                
                map.put("tleGiam", tleGiam);
                map.put("ngayTao", ngayTao);
                map.put("isVip", isVip);
                dsKhachHangList.add(map);
            }
        }

        request.setAttribute("dsKhachHangList", dsKhachHangList);
        request.setAttribute("message", message);
		request.getRequestDispatcher("/khachhang.jsp").forward(request, response);
	}
}