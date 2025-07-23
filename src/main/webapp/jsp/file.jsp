<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ page import="java.io.File" %>
 <%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>

<meta name="viewport" content="width=device-width, initial-scal=1.0">
<meta charset="UTF-8">
<title>画像一覧</title>
<script>
	funnction submitCheck(){
		if(window.confirm("削除していい？")){
			return true;
		}else{
			return false;
		}
	}
</script>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<header><h1>画像リスト2</h1></header>
	
	<main>
	<form method="post" action="./delete" onSubmit="return submitCheck()">
		<div> 
			<button type="submit">削除</button>
			<a href="./html/uploadform.html">
				<button type="button">新規登録</button>
			</a>
		</div>
		<div class="imgs" >
		<%
			String path=(String)request.getAttribute("PATH");
			if(path == null){
				request.getRequestDispatcher("upload").forward(request,response);
				return;
			}
			List<String> files=(List<String>)request.getAttribute("FILES");
			if(files !=null){
				for(String file:files){
					String pathName=path + file;
		%>
			<div class="gz">
				<div class="gzmain">
				<img src="<%=pathName%>" alt="画像ファイル">
				</div>
			<div class="info">
				<div>
					<input type="checkbox" name="check" value="<%=file%>">
					削除
				</div>
				<div><%=file %></div>
			</div>
			
			</div>
		<%		}
			} 
		%>
		
	</div>
	</form>
	</main>
</body>
</html>