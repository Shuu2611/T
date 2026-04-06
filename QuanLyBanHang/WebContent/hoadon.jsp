<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Invoice Management</title>
<link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
<div class="container">

<h1>Invoice Management</h1>

<div class="nav-links">
    <a href="index">Back to Home</a>
</div>

<c:if test="${not empty message}">
    <p style="color: blue;"><strong>Notification:</strong> ${message}</p>
</c:if>

<table border="1">
    <tr>
        <th>Invoice ID</th>
        <th>Date</th>
        <th>Employee Name</th>
        <th>Customer (ID Card)</th>
        <th>Action</th>
    </tr>
    <c:forEach var="hd" items="${dsHoaDon}">
        <tr>
            <td>${hd.mso}</td>
            <td>${hd.tdeString}</td>
            <td>${hd.nvien}</td>
            <td>${hd.khachHang}</td>
            <td>
                <button type="button" class="action-btn" onclick="editInvoice('${hd.mso}', '${hd.nvien}', '${hd.tdeString}')">Edit</button> |
                <a href="hoadon?op=all">All</a> |
                <a href="hoadon?op=detail&idhd=${hd.mso}">Details</a> |
                <a href="hoadon?op=delete&idhd=${hd.mso}">Delete</a>
            </td>
        </tr>
    </c:forEach>
</table>

<br>

<h3>Create New Invoice</h3>
<form action="hoadon" method="get">
    <div class="form-row">
        <label>Customer:</label> 
        <select name="cccd" required>
            <option value="">-- Choose Customer --</option>
            <c:forEach var="kh" items="${dsKhachHang}">
                <option value="${kh.cccd}">${kh.hten} (${kh.cccd})</option>
            </c:forEach>
        </select>
    </div>
    <div class="form-row">
        <label>Employee Name:</label> <input type="text" name="nvien" required>
    </div>
    <div class="btn-group">
        <button type="submit" name="op" value="create">Create</button>
    </div>
</form>

<br>

<h3>Update Invoice Employee</h3>
<form action="hoadon" method="get">
    <div class="form-row">
        <label>Invoice ID:</label> <input type="text" name="idhd" required>
    </div>
    <div class="form-row">
        <label>New Employee Name:</label> <input type="text" name="nvien" required>
    </div>
    <div class="form-row full-width">
        <label>Create Date (yyyy-MM-dd):</label> <input type="text" name="ngaytao" placeholder="e.g. 2026-03-24">
    </div>
    <div class="btn-group">
        <button type="submit" name="op" value="update">Update</button>
    </div>
</form>

</div>
<script>
function editInvoice(idhd, nvien, tdeString) {
    document.querySelectorAll('input[name="idhd"]').forEach(el => el.value = idhd);
    document.querySelectorAll('input[name="nvien"]').forEach(el => el.value = nvien);
    
    let dtInput = document.querySelector('input[name="ngaytao"]');
    if(dtInput && tdeString) dtInput.value = tdeString;

    window.scrollTo({ top: document.body.scrollHeight, behavior: 'smooth' });
}
</script>
</body>
</html>
