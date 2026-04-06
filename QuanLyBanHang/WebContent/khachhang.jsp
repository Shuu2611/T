<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Management</title>
<link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
<div class="container">

<h1>Customer Management</h1>

<div class="nav-links">
    <a href="index">Back to Home</a>
</div>

<c:if test="${not empty message}">
    <p style="color: blue;"><strong>Notification:</strong> ${message}</p>
</c:if>

<table border="1">
    <tr>
        <th>ID Card (CCCD)</th>
        <th>Full Name</th>
        <th>Address</th>
        <th>Discount Rate (VIP)</th>
        <th>VIP Creation Date</th>
        <th>Action</th>
    </tr>
    <c:forEach var="kh" items="${dsKhachHangList}">
        <tr>
            <td>${kh.cccd}</td>
            <td>${kh.hten}</td>
            <td>${kh.dchi}</td>
            <td>${kh.tleGiam}</td>
            <td>${kh.ngayTao}</td>
            <td>
                <button type="button" class="action-btn" onclick="editCustomer('${kh.cccd}', '${kh.hten}', '${kh.dchi}', '${kh.tleGiam}', '${kh.ngayTao}')">Edit</button> |
                <a href="khachhang?op=delete&cccd=${kh.cccd}">Delete</a>
                <c:if test="${not kh.isVip}">
                    | <button type="button" class="action-btn" style="color:var(--success-color);" onclick="upgradeVip('${kh.cccd}')">Upgrade VIP</button>
                </c:if>
            </td>
        </tr>
    </c:forEach>
</table>

<br>

<h3>Add / Update Regular Customer</h3>
<form action="khachhang" method="get">
    <div class="form-row">
        <label>ID Card:</label> <input type="text" name="cccd" required>
    </div>
    <div class="form-row">
        <label>Full Name:</label> <input type="text" name="ten" required>
    </div>
    <div class="form-row">
        <label>Address:</label> <input type="text" name="dc" required>
    </div>
    <div class="btn-group">
        <button type="submit" name="op" value="add">Add New</button>
        <button type="submit" name="op" value="update">Update</button>
    </div>
</form>

<br>

<h3>Manage VIP Customer</h3>
<form action="khachhang" method="get">
    <div class="form-row">
        <label>ID Card:</label> <input type="text" name="cccd" required>
    </div>
    <div class="form-row">
        <label>Full Name:</label> <input type="text" name="ten" required>
    </div>
    <div class="form-row">
        <label>Address:</label> <input type="text" name="dc" required>
    </div>
    <div class="form-row full-width">
        <label>Discount Rate (%):</label> <input type="number" step="any" name="giam" placeholder="e.g. 15 for 15%" required>
    </div>
    <div class="form-row full-width">
        <label>VIP Create Date (yyyy-MM-dd):</label> <input type="text" name="ngaytao" placeholder="Optional for Add">
    </div>
    <div class="btn-group">
        <button type="submit" name="op" value="addvip">Add VIP</button>
        <button type="submit" name="op" value="updatevip">Update VIP</button>
    </div>
</form>

</div>
<script>
function editCustomer(cccd, ten, dc, giam, ngaytao) {
    document.querySelectorAll('input[name="cccd"]').forEach(el => el.value = cccd);
    document.querySelectorAll('input[name="ten"]').forEach(el => el.value = ten);
    document.querySelectorAll('input[name="dc"]').forEach(el => el.value = dc);
    
    let giamInput = document.querySelector('input[name="giam"]');
    if (giamInput && giam) {
        giamInput.value = giam.replace('%', '').trim();
    }
    
    let ngayTaoInput = document.querySelector('input[name="ngaytao"]');
    if (ngayTaoInput && ngaytao) {
        ngayTaoInput.value = ngaytao;
    }

    window.scrollTo({ top: document.body.scrollHeight, behavior: 'smooth' });
}

function upgradeVip(cccd) {
    let rawPercent = prompt("Enter discount percentage (1-100):", "10");
    if (rawPercent) {
        let percent = parseInt(rawPercent);
        if (percent >= 1 && percent <= 100) {
            let giam = percent / 100.0;
            window.location.href = "khachhang?op=upgrade&cccd=" + cccd + "&giam=" + giam;
        } else {
            alert("Please enter a valid percentage between 1 and 100.");
        }
    }
}
</script>
</body>
</html>

