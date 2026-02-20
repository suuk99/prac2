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
<title>출고매출이익</title>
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
	.right {
		text-align: right;
	}
	.width140 {
		width: 140px;
	}
</style>
</head>
<body>
<%@ include file="header.jsp" %>
<section>
<h2>(제품별)출고매출이익통계</h2>
<table border="1">
	<tr>
		<th class="width140">제품코드</th>
		<th class="width140">제품명</th>
		<th class="width140">출고수량</th>
		<th class="width140 right">출고매출이익</th>
	</tr>
<%
	request.setCharacterEncoding("utf-8");
	Connection conn = null;
	PreparedStatement pstmt = null;
	ResultSet rs = null;
	
	try {
		conn = DB.getConnection();
		String sql = "SELECT p.p_code, p.p_name, t.t_cnt, t.t_cnt * (p.p_outcost-p.p_incost) AS p_outcost " +
				"FROM tbl_product_01 AS p " + 
				"INNER JOIN (SELECT p_code, SUM(t_cnt) t_cnt " +  
				      "FROM tbl_inout_01 " + 
				      "WHERE t_type='O' " + 
				      "GROUP BY p_code) AS t " +
				"ON p.p_code = t.p_code";
		pstmt = conn.prepareStatement(sql);
		rs = pstmt.executeQuery();
		
		while (rs.next()) {
%>
	<tr>
		<td><%= rs.getString("p_code") %></td>
		<td><%= rs.getString("p_name") %></td>
		<td><%= rs.getString("t_cnt") %></td>
		<td class="right">￦<%= String.format("%,d", rs.getInt("p_outcost")) %></td>
	</tr>
<%
		}
	} catch(Exception e) {
		e.printStackTrace();
	}
	
	try {
		conn = DB.getConnection();
		String sql = "SELECT SUM(t.t_cnt) AS t_cnt, SUM(t.t_cnt * (p.p_outcost-p.p_incost)) AS p_outcost " +
				"FROM tbl_product_01 AS p " + 
				"INNER JOIN (SELECT p_code, SUM(t_cnt) t_cnt " +  
				      "FROM tbl_inout_01 " + 
				      "WHERE t_type='O' " + 
				      "GROUP BY p_code) AS t " +
				"ON p.p_code = t.p_code";
		pstmt = conn.prepareStatement(sql);
		rs = pstmt.executeQuery();
		rs.next();
	} catch(Exception e) {
		e.printStackTrace();
	}
%>	
	<tr>
		<td colspan="2">합 계</td>
		<td><%= rs.getString("t_cnt") %></td>
		<td class="right">￦<%= String.format("%,d", rs.getInt("p_outcost")) %></td>
	</tr>
</table>
</section>
<%@ include file="footer.jsp" %>
</body>
</html>