package service;

import java.util.ArrayList;
import java.util.List;

import javax.ws.rs.*;
import javax.ws.rs.core.MediaType;

import model.HangHoa;

@Path("/hanghoa")
public class HangHoaService {
//	Dung GET cho tat ca API de de dang test tren trinh duyet hoac client
	
    static List<HangHoa> ds = new ArrayList<>();
    static int AUTO_ID = 6;

    static {
        ds.add(new HangHoa("HH1", "Laptop Dell XPS", "Dell", 10, 25000000));
        ds.add(new HangHoa("HH2", "Chuot Logitech MX3", "Logitech", 50, 1500000));
        ds.add(new HangHoa("HH3", "Ban Phim Razer BlackWidow", "Razer", 30, 2200000));
        ds.add(new HangHoa("HH4", "Man Hinh Samsung 27inch", "Samsung", 15, 7500000));
        ds.add(new HangHoa("HH5", "Tai Nghe Sony WH-1000XM5", "Sony", 20, 8900000));
    }

    @GET
    @Path("/all")
    @Produces(MediaType.APPLICATION_JSON)
    public List<HangHoa> getAll(){
        return ds;
    }

    @GET
    @Path("/add/{ten}/{nsx}/{sl}/{gia}")
    @Produces(MediaType.TEXT_PLAIN)
    public String add(@PathParam("ten") String ten,
                      @PathParam("nsx") String nsx,
                      @PathParam("sl") int sl,
                      @PathParam("gia") double gia) {
        String id = "HH" + AUTO_ID++;
        HangHoa hh = new HangHoa(id, ten, nsx, sl, gia);
        ds.add(hh);
        return "Da them hang hoa: " + id;
    }

    @GET
    @Path("/get/{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public HangHoa get(@PathParam("id") String id){

        for(HangHoa hh : ds){
            if(hh.getMso().equals(id))
                return hh;
        }

        return null;
    }
    
    @GET
    @Path("/update/{id}/{ten}/{nsx}/{sl}/{gia}")
    @Produces(MediaType.TEXT_PLAIN)
    public String update(@PathParam("id") String id,
                         @PathParam("ten") String ten,
                         @PathParam("nsx") String nsx,
                         @PathParam("sl") int sl,
                         @PathParam("gia") double gia) {
        for(HangHoa hh : ds){
            if(hh.getMso().equals(id)){
                hh.setTen(ten);
                hh.setNsxuat(nsx);
                hh.setSoLuongTonKho(sl);
                hh.setGia(gia);
                return "Da cap nhat hang hoa";
            }
        }
        return "Khong tim thay hang hoa";
    }


    @GET
    @Path("/deductstock/{id}/{sl}")
    @Produces(MediaType.TEXT_PLAIN)
    public String deductStock(@PathParam("id") String id, @PathParam("sl") int sl) {
        for (HangHoa hh : ds) {
            if (hh.getMso().equals(id)) {
                hh.setSoLuongTonKho(hh.getSoLuongTonKho() - sl);
                return "Da tru ton kho";
            }
        }
        return "Khong tim thay hang hoa";
    }

    @GET
    @Path("/addstock/{id}/{sl}")
    @Produces(MediaType.TEXT_PLAIN)
    public String addStock(@PathParam("id") String id, @PathParam("sl") int sl) {
        for (HangHoa hh : ds) {
            if (hh.getMso().equals(id)) {
                hh.setSoLuongTonKho(hh.getSoLuongTonKho() + sl);
                return "Da cong ton kho";
            }
        }
        return "Khong tim thay hang hoa";
    }

    @GET
    @Path("/delete/{id}")
    @Produces(MediaType.TEXT_PLAIN)
    public String delete(@PathParam("id") String id){

        for(HangHoa hh : ds){
            if(hh.getMso().equals(id)){
                ds.remove(hh);
                return "Da xoa hang hoa";
            }
        }

        return "Khong tim thay hang hoa";
    }
}