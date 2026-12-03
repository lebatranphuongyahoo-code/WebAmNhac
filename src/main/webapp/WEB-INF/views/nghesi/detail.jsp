<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<% request.setAttribute("pageTitle", "Chi tiết nghệ sĩ"); %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<article class="card artist-hero">
  <div class="avatar large"><c:out value="${fn:toUpperCase(fn:substring(ngheSi.tenNgheSi, 0, 1))}"/></div>
  <div><h1><c:out value="${ngheSi.tenNgheSi}"/></h1><p><c:out value="${ngheSi.quocGia}"/></p><p><c:out value="${ngheSi.tieuSu}"/></p></div>
</article>
<section aria-labelledby="artist-songs-title">
  <div class="section-header"><h2 id="artist-songs-title">Bài hát</h2></div>
  <c:choose>
    <c:when test="${empty baiHatList}"><p class="empty-state">Nghệ sĩ này chưa có bài hát trong thư viện.</p></c:when>
    <c:otherwise>
      <div class="grid"><c:forEach var="b" items="${baiHatList}"><article class="card card-interactive"><a class="card-title" href="${pageContext.request.contextPath}/baihat/detail?id=${b.id}"><c:out value="${b.tenBaiHat}"/></a><p class="card-meta"><c:out value="${b.tenTheLoai}"/></p></article></c:forEach></div>
    </c:otherwise>
  </c:choose>
</section>
<section aria-labelledby="artist-albums-title">
  <div class="section-header"><h2 id="artist-albums-title">Album</h2></div>
  <c:choose>
    <c:when test="${empty albumList}"><p class="empty-state">Nghệ sĩ này chưa có album trong thư viện.</p></c:when>
    <c:otherwise>
      <div class="grid"><c:forEach var="a" items="${albumList}"><article class="card"><h3><c:out value="${a.tenAlbum}"/></h3><p class="card-meta"><c:out value="${a.namPhatHanh}"/></p></article></c:forEach></div>
    </c:otherwise>
  </c:choose>
</section>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
