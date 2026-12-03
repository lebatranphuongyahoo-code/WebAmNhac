<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<% request.setAttribute("pageTitle", "Nghệ sĩ"); %>
<% request.setAttribute("extraCss", "artist.css"); %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<c:if test="${not empty error}"><p class="alert alert-error" role="alert"><c:out value="${error}"/></p></c:if>
<div class="section-header"><div><h1>Nghệ sĩ</h1><p class="muted">Những nghệ sĩ góp giọng trong thư viện âm nhạc.</p></div></div>
<c:choose>
  <c:when test="${empty ngheSiList}"><p class="empty-state">Chưa có nghệ sĩ để hiển thị.</p></c:when>
  <c:otherwise>
    <div class="grid">
      <c:forEach var="n" items="${ngheSiList}">
        <article class="card card-interactive artist-card">
          <div class="avatar" aria-hidden="true"><c:out value="${fn:toUpperCase(fn:substring(n.tenNgheSi, 0, 1))}"/></div>
          <a class="card-title" href="${pageContext.request.contextPath}/nghesi/detail?id=${n.id}"><c:out value="${n.tenNgheSi}"/></a>
          <p class="card-meta"><c:out value="${empty n.quocGia ? 'Quốc gia chưa cập nhật' : n.quocGia}"/></p>
          <c:choose>
            <c:when test="${not empty n.tieuSu}"><p class="artist-card-bio"><c:out value="${n.tieuSu}"/></p></c:when>
            <c:otherwise><p class="artist-card-bio muted">Tiểu sử đang được cập nhật.</p></c:otherwise>
          </c:choose>
          <a class="artist-card-link" href="${pageContext.request.contextPath}/nghesi/detail?id=${n.id}">Xem hồ sơ nghệ sĩ <span aria-hidden="true">→</span></a>
        </article>
      </c:forEach>
    </div>
  </c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
