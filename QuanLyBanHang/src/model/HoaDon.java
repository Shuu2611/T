package model;

import java.util.List;

public class HoaDon {

    private String mso;
    private java.util.Date tde;
    private String nvien;

    private String idkhachHang;
    private List<ChiTiet> chiTietList;

    public HoaDon() {}

    public HoaDon(String mso, java.util.Date tde, String nvien) {
        this.mso = mso;
        this.tde = tde;
        this.nvien = nvien;
    }

    public String getMso() {
        return mso;
    }

    public void setMso(String mso) {
        this.mso = mso;
    }

    public java.util.Date getTde() {
        return tde;
    }


	public void setTde(java.util.Date tde) {
        this.tde = tde;
    }

    public String getTdeString() {
        if (tde == null) return null;
        return new java.text.SimpleDateFormat("yyyy-MM-dd").format(tde);
    }

    public String getNvien() {
        return nvien;
    }

    public String getKhachHang() {
		return idkhachHang;
	}

	public void setKhachHang(String idkhachHang) {
		this.idkhachHang = idkhachHang;
	}

	public List<ChiTiet> getChiTietList() {
		return chiTietList;
	}

	public void setChiTietList(List<ChiTiet> chiTietList) {
		this.chiTietList = chiTietList;
	}

	public void setNvien(String nvien) {
        this.nvien = nvien;
    }

    public double tong() {
        double sum = 0;
        if (chiTietList != null) {
            for (ChiTiet ct : chiTietList) {
                sum += ct.getSluong() * ct.getDgia();
            }
        }
        return sum;
    }

    public void nhap() {}

    public void in() {}
}