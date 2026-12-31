<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>게시글 내용 보기</title>

<link rel="icon" type="image/png"
	href="/images/favicon_io/favicon-16x16.png">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65"
	crossorigin="anonymous">
<link href="/css/common.css" rel="stylesheet" />

<style>
#table td {
	text-align: center;
}

#table td:nth-of-type(1), #table td:nth-of-type(3) {
	width: 150px;
	background-color: #888;
	color: white;
	font-weight: bold;
}

#table td:nth-of-type(2), #table td:nth-of-type(4) {
	width: 250px;
}

#table tr:nth-of-type(4) td:nth-of-type(2) {
	height: 300px;
	text-align: left;
	vertical-align: top;
	white-space: pre-wrap; /* 엔터(줄바꿈) 그대로 출력 */
}

#table tr:last-of-type>td {
	background-color: #fff;
}

input[type="button"] {
	width: 100px;
}
</style>

</head>
<body>
	<main>
		<!-- 메뉴 리스트 -->
		<%@include file="/WEB-INF/include/menus.jsp"%>

		<h2>${ menu_id }게시글보기</h2>

		<table id="table">
			<tr>
				<td>글번호</td>
				<td>${ board.idx }</td>
				<td>조회수</td>
				<td>${ board.hit }</td>
			</tr>
			<tr>
				<td>작성자</td>
				<td>${ board.writer }</td>
				<td>작성일</td>
				<td>${ board.regdate }</td>
			</tr>

			<tr>
				<td>제목</td>
				<td colspan="3">${ board.title }</td>
			</tr>
			<tr>
				<td>내용</td>
				<td colspan="3">${ board.content }</td>
			</tr>
			         <tr>
            <td colspan="4">
               <a class="btn btn-primary btn-sm" href="/Board/WriteForm?menu_id=${ menu_id }">새글 쓰기</a>
               <a class="btn btn-warning btn-sm" href="/Board/UpdateForm?idx=${ board.idx }&menu_id=${ menu_id }">수정</a>
               <a class="btn btn-danger btn-sm" href="/Board/Delete/${ menu_id }/${ board.idx }" onclick="return confirm('정말 삭제하시겠습니까?');">삭제</a>
               <a class="btn btn-secondary btn-sm" href="/Board/List?menu_id=${ menu_id }">목록</a>
               <a class="btn btn-dark btn-sm" href="/">Home</a>
            </td>
         </tr>



		</table>
	</main>
</body>
</html>
