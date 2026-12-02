<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<% request.setAttribute("pageTitle", "Chi tiết nghệ sĩ"); %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="card artist-hero">
  <div class="avatar large"><c:out value="${fn:toUpperCase(fn:substring(ngheSi.tenNgheSi, 0, 1))}"/></div>
  <div><h1><c:out value="${ngheSi.tenNgheSi}"/></h1><p><c:out value="${ngheSi.quocGia}"/></p><p><c:out value="${ngheSi.tieuSu}"/></p></div>
</div>
<h2>Bài hát</h2>
<div class="grid"><c:forEach var="b" items="${baiHatList}"><div class="card"><a href="${pageContext.request.contextPath}/baihat/detail?id=${b.id}"><c:out value="${b.tenBaiHat}"/></a><p class="muted"><c:out value="${b.tenTheLoai}"/></p></div></c:forEach></div>
<h2>Album</h2>
<div class="grid"><c:forEach var="a" items="${albumList}"><div class="card"><b><c:out value="${a.tenAlbum}"/></b></div></c:forEach></div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
