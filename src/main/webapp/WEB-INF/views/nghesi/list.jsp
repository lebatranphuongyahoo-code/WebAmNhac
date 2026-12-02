<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<% request.setAttribute("pageTitle", "Nghệ sĩ"); %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h1>Nghệ sĩ</h1>
<div class="grid">
<c:forEach var="n" items="${ngheSiList}">
  <article class="card artist-card">
    <div class="avatar">${fn:toUpperCase(fn:substring(n.tenNgheSi, 0, 1))}</div>
    <h2><a href="${pageContext.request.contextPath}/nghesi/detail?id=${n.id}"><c:out value="${n.tenNgheSi}"/></a></h2>
    <p class="muted"><c:out value="${n.quocGia}"/></p>
  </article>
</c:forEach>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
