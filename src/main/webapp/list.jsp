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
<title>입출고내역조회</title>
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
	.width80 {
		width: 80px;
	}
	.width140 {
		width: 140px;
	}
	.width180 {
		width: 180px;
	}
</style>
</head>
<body>
<%@ include file="header.jsp" %>
<section>
<h2>입출고내역조회</h2>
<table border="1">
	<tr>
		<th class="width180">입출고번호</th>
		<th class="width140">제품코드</th>
		<th class="width180">제품명</th>
		<th class="width140">입출고구분</th>
		<th class="width80">수량</th>
		<th class="width140">거래처</th>
		<th class="width180">거래일자</th>
	</tr>
<%
	request.setCharacterEncoding("utf-8");
	Connection conn = null;
	PreparedStatement pstmt = null;
	ResultSet rs = null;
	
	String t_type = "";
	String c_code = "";
	
	try {
		conn = DB.getConnection();
		String sql = "SELECT i.t_no, i.p_code, p.p_name, i.t_type, i.t_cnt, i.c_code, i.t_date " +
					 "FROM tbl_inout_01 AS i " +
					 "INNER JOIN tbl_product_01 AS p " +
					 "ON i.p_code = p.p_code";
		pstmt = conn.prepareStatement(sql);
		rs = pstmt.executeQuery();
		
		while (rs.next()) {
			t_type = rs.getString("t_type");
			c_code = rs.getString("c_code");
			
			if (t_type.equals("I")) {
				t_type = "입고";
			}
			if (t_type.equals("O")) {
				t_type = "출고";
			}
			if (c_code.equals("10")) {
				c_code = "서울공장";
			}
			if (c_code.equals("20")) {
				c_code = "울산공장";
			}
			if (c_code.equals("30")) {
				c_code = "부산상사";
			}
			if (c_code.equals("40")) {
				c_code = "광주상사";
			}
			if (c_code.equals("50")) {
				c_code = "대전상사";
			}
%>
	<tr>
		<td><%= rs.getString("t_no") %></td>
		<td><%= rs.getString("p_code") %></td>
		<td><%= rs.getString("p_name") %></td>
		<td><%= t_type %></td>
		<td><%= rs.getString("t_cnt") %></td>
		<td><%= c_code %></td>
		<td><%= rs.getString("t_date") %></td>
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