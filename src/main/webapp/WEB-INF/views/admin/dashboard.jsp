<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<%@ include file="/WEB-INF/views/admin/_nav.jspf" %>
<h1>Tổng quan quản trị</h1>
<div class="grid">
  <div class="card">Bài hát: <strong><c:out value="${songs}"/></strong></div>
  <div class="card">Nghệ sĩ: <strong><c:out value="${artists}"/></strong></div>
  <div class="card">Album: <strong><c:out value="${albums}"/></strong></div>
  <div class="card">Tài khoản: <strong><c:out value="${users}"/></strong></div>
  <div class="card">Lượt xem bài hát: <strong><c:out value="${views}"/></strong></div>
</div>
<h2>Bài hát được xem nhiều</h2>
<ol><c:forEach var="song" items="${top}">
  <li><a href="${pageContext.request.contextPath}/baihat/detail?id=${song.id}"><c:out value="${song.tenBaiHat}"/></a> — <c:out value="${song.luotNghe}"/> lượt</li>
</c:forEach></ol>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
