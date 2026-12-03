<%@ page contentType="text/html;charset=UTF-8" %>
<% request.setAttribute("pageTitle","Trang chủ"); %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<c:if test="${not empty error}"><p class="alert alert-error" role="alert"><c:out value="${error}"/></p></c:if>
<section class="hero">
  <div class="hero-content">
    <span class="hero-badge">Không gian âm nhạc của bạn</span>
    <h1>Khám phá âm nhạc Việt và thế giới</h1>
    <p>Tìm bài hát, nghệ sĩ và album yêu thích. Lưu lại những giai điệu muốn nghe thêm lần nữa.</p>
    <div class="hero-actions">
      <a class="btn" href="${pageContext.request.contextPath}/baihat">Khám phá bài hát</a>
      <a class="btn btn-secondary" href="${pageContext.request.contextPath}/nghesi">Gặp gỡ nghệ sĩ</a>
    </div>
  </div>
</section>

<section aria-labelledby="new-songs-title">
  <div class="section-header">
    <h2 id="new-songs-title">Bài hát mới</h2>
    <a href="${pageContext.request.contextPath}/baihat">Xem tất cả</a>
  </div>
  <c:choose>
    <c:when test="${empty baiHatMoi}"><p class="empty-state">Chưa có bài hát để hiển thị.</p></c:when>
    <c:otherwise>
      <div class="grid">
        <c:forEach var="b" items="${baiHatMoi}">
          <article class="card card-interactive">
            <a class="card-title" href="${pageContext.request.contextPath}/baihat/detail?id=${b.id}"><c:out value="${b.tenBaiHat}"/></a>
            <p class="card-meta"><c:out value="${b.tenNgheSi}"/></p>
            <span class="badge badge-neutral"><c:out value="${b.tenTheLoai}"/></span>
          </article>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</section>

<section aria-labelledby="popular-songs-title">
  <div class="section-header"><h2 id="popular-songs-title">Được nghe nhiều</h2></div>
  <c:choose>
    <c:when test="${empty topBaiHat}"><p class="empty-state">Chưa có lượt nghe để xếp hạng.</p></c:when>
    <c:otherwise>
      <div class="grid">
        <c:forEach var="b" items="${topBaiHat}">
          <article class="card card-interactive">
            <a class="card-title" href="${pageContext.request.contextPath}/baihat/detail?id=${b.id}"><c:out value="${b.tenBaiHat}"/></a>
            <p class="card-meta"><c:out value="${b.tenNgheSi}"/></p>
            <div class="card-footer-row"><span><c:out value="${b.luotNghe}"/> lượt nghe</span><span class="badge"><c:out value="${b.tenTheLoai}"/></span></div>
          </article>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</section>

<section aria-labelledby="featured-artists-title">
  <div class="section-header">
    <h2 id="featured-artists-title">Nghệ sĩ nổi bật</h2>
    <a href="${pageContext.request.contextPath}/nghesi">Xem tất cả</a>
  </div>
  <c:choose>
    <c:when test="${empty nghesiNoiBat}"><p class="empty-state">Chưa có nghệ sĩ để hiển thị.</p></c:when>
    <c:otherwise>
      <div class="grid">
        <c:forEach var="n" items="${nghesiNoiBat}">
          <article class="card card-interactive artist-card">
            <div class="avatar" aria-hidden="true"><c:out value="${fn:toUpperCase(fn:substring(n.tenNgheSi, 0, 1))}"/></div>
            <a class="card-title" href="${pageContext.request.contextPath}/nghesi/detail?id=${n.id}"><c:out value="${n.tenNgheSi}"/></a>
            <p class="card-meta"><c:out value="${n.quocGia}"/></p>
          </article>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</section>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
