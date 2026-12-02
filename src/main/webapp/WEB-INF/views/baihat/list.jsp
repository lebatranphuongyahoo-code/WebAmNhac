<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle","Bài hát"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h1>Danh sách bài hát</h1>
<form method="get" action="${pageContext.request.contextPath}/baihat">
  <select name="theloai"><option value="">Tất cả thể loại</option><c:forEach var="t" items="${theloais}"><option value="${t.id}" ${t.id==theloaiId?'selected':''}><c:out value="${t.tenTheLoai}"/></option></c:forEach></select>
  <button class="btn">Lọc</button>
</form>
<div class="grid"><c:forEach var="b" items="${data.items}"><div class="card"><h3><a href="${pageContext.request.contextPath}/baihat/detail?id=${b.id}"><c:out value="${b.tenBaiHat}"/></a></h3><p><c:out value="${b.tenNgheSi}"/> · <c:out value="${b.tenTheLoai}"/></p><small><c:out value="${b.luotNghe}"/> lượt nghe</small></div></c:forEach></div>
<nav><c:if test="${data.page>1}"><a class="btn" href="?page=${data.page-1}&theloai=${theloaiId}">Trước</a></c:if><c:forEach begin="1" end="${data.totalPages}" var="p"><a href="?page=${p}&theloai=${theloaiId}">${p}</a> </c:forEach><c:if test="${data.page<data.totalPages}"><a class="btn" href="?page=${data.page+1}&theloai=${theloaiId}">Sau</a></c:if></nav>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
