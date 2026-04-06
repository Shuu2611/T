package model;

public class HangHoa {

    private String mso;
    private String ten;
    private String nsxuat;
    private int soLuongTonKho;
    private double gia;

    public HangHoa() {}

    public HangHoa(String mso, String ten, String nsxuat) {
        this.mso = mso;
        this.ten = ten;
        this.nsxuat = nsxuat;
        this.soLuongTonKho = 0;
        this.gia = 0;
    }

    public HangHoa(String mso, String ten, String nsxuat, int soLuongTonKho) {
        this.mso = mso;
        this.ten = ten;
        this.nsxuat = nsxuat;
        this.soLuongTonKho = soLuongTonKho;
        this.gia = 0;
    }

    public HangHoa(String mso, String ten, String nsxuat, int soLuongTonKho, double gia) {
        this.mso = mso;
        this.ten = ten;
        this.nsxuat = nsxuat;
        this.soLuongTonKho = soLuongTonKho;
        this.gia = gia;
    }

    public String getMso() {
        return mso;
    }

    public void setMso(String mso) {
        this.mso = mso;
    }

    public String getTen() {
        return ten;
    }

    public void setTen(String ten) {
        this.ten = ten;
    }

    public String getNsxuat() {
        return nsxuat;
    }

    public void setNsxuat(String nsxuat) {
        this.nsxuat = nsxuat;
    }

    public int getSoLuongTonKho() {
        return soLuongTonKho;
    }

    public void setSoLuongTonKho(int soLuongTonKho) {
        this.soLuongTonKho = soLuongTonKho;
    }

    public double getGia() {
        return gia;
    }

    public void setGia(double gia) {
        this.gia = gia;
    }

    public void nhap() {}

    public void in() {}
}