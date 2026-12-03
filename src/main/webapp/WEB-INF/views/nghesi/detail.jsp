<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<% request.setAttribute("pageTitle", "Chi tiết nghệ sĩ"); %>
<% request.setAttribute("extraCss", "artist.css"); %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<nav class="artist-breadcrumb" aria-label="Đường dẫn">
  <a href="${pageContext.request.contextPath}/nghesi">Nghệ sĩ</a><span aria-hidden="true">/</span>
  <span aria-current="page"><c:out value="${ngheSi.tenNgheSi}"/></span>
</nav>
<article class="artist-profile card" aria-labelledby="artist-name">
  <div class="artist-profile-image">
    <div class="avatar artist-avatar" aria-hidden="true"><c:out value="${fn:toUpperCase(fn:substring(ngheSi.tenNgheSi, 0, 1))}"/></div>
  </div>
  <div class="artist-profile-content">
    <span class="badge badge-neutral">Hồ sơ nghệ sĩ</span>
    <h1 id="artist-name"><c:out value="${ngheSi.tenNgheSi}"/></h1>
    <dl class="artist-facts">
      <div><dt>Quốc gia</dt><dd><c:out value="${empty ngheSi.quocGia ? 'Chưa cập nhật' : ngheSi.quocGia}"/></dd></div>
      <div><dt>Bài hát trong thư viện</dt><dd><c:out value="${fn:length(baiHatList)}"/> bài</dd></div>
      <div><dt>Album</dt><dd><c:out value="${fn:length(albumList)}"/> album</dd></div>
    </dl>
    <section class="artist-biography" aria-labelledby="artist-bio-title">
      <h2 id="artist-bio-title">Tiểu sử và sự nghiệp</h2>
      <c:choose>
        <c:when test="${not empty ngheSi.tieuSu}"><div class="artist-biography-text"><c:out value="${ngheSi.tieuSu}"/></div></c:when>
        <c:otherwise><p class="muted">Thông tin tiểu sử đang được cập nhật.</p></c:otherwise>
      </c:choose>
    </section>
  </div>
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
      <div class="grid"><c:forEach var="a" items="${albumList}"><article class="card artist-album-card"><h3><c:out value="${a.tenAlbum}"/></h3><p class="card-meta"><c:out value="${empty a.namPhatHanh ? 'Chưa cập nhật năm phát hành' : a.namPhatHanh}"/></p></article></c:forEach></div>
    </c:otherwise>
  </c:choose>
</section>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
