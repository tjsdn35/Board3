<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>새 게시글 추가</title>

<link rel="icon" type="image/png"
   href="/images/favicon_io/favicon-16x16.png">
<link href="/css/common.css" rel="stylesheet" />

<style>
#table td {
   text-align: center;
}

#table td:nth-of-type(1) {
   width: 200px;
   background-color: #888;
   color: white;
   font-weight: bold;
}

#table tr:last-of-type>td {
   background-color: #fff;
}

input[type="text"] {
   width: 100%;
}

textarea {
   width: 100%;
   height: 300px;
}

input[type="submit"], input[type="button"] {
   width: 100px;
}

.red {
   color: red;
   font-weight: bold;
}
</style>

</head>
<body>
   <main>
      <!-- 메뉴 리스트 -->
      <%@include file="/WEB-INF/include/menus.jsp"%>

      <h2>${ menu_id } 새 게시글 추가</h2>
      <form action="/Board/Write" method="POST">
         <input type="hidden" name="menu_id" value="${ menu_id }" />
         <table id="table">
            <tr>
               <td><span class="red">*</span> 제목</td>
               <td><input type="text" name="title" placeholder="제목" /></td>
            </tr>
            <tr>
               <td><span class="red">*</span> 작성자 이름</td>
               <td><input type="text" name="writer" placeholder="작성자" /></td>
            </tr>
            <tr>
               <td>내용</td>
               <td><textarea name="content" maxlength="1200"></textarea></td>
            </tr>
            <tr>
               <td colspan="2"><input type="submit" value="등록" />&nbsp;&nbsp;
                  <input type="button" value="목록"
                  onclick="location.href='/Board/List?menu_id=${ menu_id }'" />&nbsp;&nbsp;
                  <input type="button" value="Home" onclick="location.href='/'" />
               </td>
            </tr>
         </table>
      </form>
   </main>

   <script>
      const formEl   = document.querySelector('form');
      const titleEl  = document.querySelector('[name="title"]');
      const writerEl = document.querySelector('[name="writer"]');

      // submit 클릭 시 필수 입력 체크
      formEl.addEventListener('submit', function(e) {
         if (titleEl.value.trim().length == 0) {
            alert('제목을 입력하세요');
            titleEl.focus();
            e.preventDefault();
            return;
         }
         if (writerEl.value.trim().length == 0) {
            alert('작성자를 입력하세요');
            writerEl.focus();
            e.preventDefault();
            return;
         }
      });
   </script>

</body>
</html>
