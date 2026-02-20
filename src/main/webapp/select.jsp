<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="prac1.DB"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>제품조회</title>
<style>
	section {
		background: ghostwhite;
		height: 640px;
		padding: 20px;
	}
	section h2 {
		text-align: center;
	}
	table {
		margin-left: auto;
		margin-right: auto;
	}
	td {
		text-align: center;
	}
	.width120 {
		width: 120px;
	}
	.width200 {
		width: 200px;
	}
	.right {
		text-align: right;
	}
</style>
</head>
<body>
<%@ include file="header.jsp" %>
<section>
<h2>제품조회</h2>
<table border="1">
	<tr>
		<th class="width120">제품코드</th>
		<th class="width200">제품명</th>
		<th class="width120">사이즈</th>
		<th class="width120 right">매입단가</th>
		<th class="width120 right">출고단가</th>
	</tr>
	
<%
	request.setCharacterEncoding("utf-8");
	Connection conn = null;
	PreparedStatement pstmt = null;
	ResultSet rs = null;
	
	try {
		conn = DB.getConnection();
		String sql = "SELECT * FROM tbl_product_01";
		pstmt = conn.prepareStatement(sql);
		rs = pstmt.executeQuery();
		
		while(rs.next()) {
%>
	<tr>
		<td><%= rs.getString("p_code") %></td>
		<td><%= rs.getString("p_name") %></td>
		<td><%= rs.getInt("p_size") + "mm" %></td>
		<td class="right"><%= "￦" + String.format("%,d", rs.getInt("p_incost")) %></td>
		<td class="right"><%= "￦" + String.format("%,d", rs.getInt("p_outcost")) %></td>
	</tr>
<% 
			
		}
	} catch(Exception e) {
		e.printStackTrace();
	}
%>
<%
	try {
		conn = DB.getConnection();
		String sql = "SELECT SUM(p_incost) AS p_incost, SUM(p_outcost) AS p_outcost " + 
					 "FROM tbl_product_01";
		
		pstmt = conn.prepareStatement(sql);
		rs = pstmt.executeQuery();
		
		while(rs.next()) {
%>
	<tr>
		<td colspan="3">합 계</td>
		<td class="right"><%= "￦" + String.format("%,d", rs.getInt("p_incost")) %></td>
		<td class="right"><%= "￦" + String.format("%,d", rs.getInt("p_outcost")) %></td>
	</tr>
<%			
		}
	} catch(Exception e) {
		e.printStackTrace();
	}
%>
</table>
</section>
<%@ include file="footer.jsp" %>
</body>
</html>