<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>header</title>
<style>
	body {
		margin: 0;
		padding: 0;
	}
	header {
		background: blue;
		padding: 10px;
		color: white;
		text-align: center;
	}
	nav {
		background: pink;
		padding: 0.1px;
	}
	ul li {
		list-style: none;
		display: inline-block;
	}
	ul li a {
		margin-right: 30px;
		text-decoration: none;
		font-size: 1.1rem;
		color: purple;
		font-weight: bold;
	}
</style>
</head>
<body>
<header>
	<h1>물류창고 입출고 프로그램ver2020-02</h1>
</header>
<nav>
	<ul>
		<li><a href="select.jsp">제품조회</a></li>
		<li><a href="insert.jsp">입출고등록</a></li>
		<li><a href="list.jsp">입출고내역조회</a></li>
		<li><a href="sale.jsp">출고매출이익</a></li>
		<li><a href="index.jsp">홈으로</a></li>
	</ul>
</nav>
</body>
</html>