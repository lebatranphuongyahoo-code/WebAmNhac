<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Tìm kiếm"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<div class="section-header"><div><h1>Tìm kiếm</h1><c:if test="${not empty fn:trim(q)}"><p class="muted">Kết quả cho <strong><c:out value="${q}"/></strong></p></c:if></div></div>
<c:choose>
  <c:when test="${not empty error}"><p class="alert alert-error" role="alert"><c:out value="${error}"/></p></c:when>
  <c:when test="${empty fn:trim(q)}"><p class="empty-state">Nhập tên bài hát, nghệ sĩ hoặc thể loại để tìm kiếm.</p></c:when>
  <c:when test="${empty baiHats and empty ngheSis}"><p class="empty-state">Không tìm thấy kết quả phù hợp. Hãy thử từ khóa khác.</p></c:when>
</c:choose>
<c:if test="${not empty baiHats}">
  <section aria-labelledby="song-results-title">
    <div class="section-header"><h2 id="song-results-title">Bài hát</h2></div>
    <div class="grid">
      <c:forEach var="b" items="${baiHats}">
        <article class="card card-interactive">
          <a class="card-title" href="${pageContext.request.contextPath}/baihat/detail?id=${b.id}"><c:out value="${b.tenBaiHat}"/></a>
          <p class="card-meta"><c:out value="${b.tenNgheSi}"/></p>
          <span class="badge badge-neutral"><c:out value="${b.tenTheLoai}"/></span>
        </article>
      </c:forEach>
    </div>
  </section>
</c:if>
<c:if test="${not empty ngheSis}">
  <section aria-labelledby="artist-results-title">
    <div class="section-header"><h2 id="artist-results-title">Nghệ sĩ</h2></div>
    <div class="grid">
      <c:forEach var="n" items="${ngheSis}">
        <article class="card card-interactive artist-card">
          <div class="avatar" aria-hidden="true"><c:out value="${fn:toUpperCase(fn:substring(n.tenNgheSi, 0, 1))}"/></div>
          <a class="card-title" href="${pageContext.request.contextPath}/nghesi/detail?id=${n.id}"><c:out value="${n.tenNgheSi}"/></a>
          <p class="card-meta"><c:out value="${n.quocGia}"/></p>
        </article>
      </c:forEach>
    </div>
  </section>
</c:if>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
