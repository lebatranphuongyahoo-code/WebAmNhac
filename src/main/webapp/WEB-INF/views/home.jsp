<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Trang chủ"); %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<header class="music-intro">
  <h1>Khám phá âm nhạc</h1>
  <p>Bài hát, nghệ sĩ và những câu chuyện phía sau giai điệu.</p>
</header>
<c:choose>
  <c:when test="${not empty error}"><p class="alert alert-error" role="alert"><c:out value="${error}"/></p></c:when>
  <c:otherwise>
    <section class="music-section" aria-labelledby="new-songs-title">
      <div class="section-header">
        <h2 id="new-songs-title">Bài hát mới</h2>
        <a href="${ctx}/baihat">Xem tất cả <svg class="icon" aria-hidden="true"><use href="${icons}#arrow"/></svg></a>
      </div>
      <c:choose>
        <c:when test="${empty baiHatMoi}"><p class="empty-state">Thư viện chưa có bài hát.</p></c:when>
        <c:otherwise>
          <div class="music-grid">
            <c:forEach var="song" items="${baiHatMoi}" varStatus="i">
              <article class="music-card">
                <a href="${ctx}/baihat/detail?id=${song.id}" class="music-card-link">
                  <div class="music-art tone-${i.index mod 4}" aria-hidden="true"><svg class="icon"><use href="${icons}#disc"/></svg></div>
                  <h3><c:out value="${song.tenBaiHat}"/></h3>
                  <p><c:out value="${song.tenNgheSi}"/> · <c:out value="${song.tenTheLoai}"/></p>
                </a>
              </article>
            </c:forEach>
          </div>
        </c:otherwise>
      </c:choose>
    </section>

    <section class="music-section" aria-labelledby="popular-songs-title">
      <div class="section-header"><h2 id="popular-songs-title">Bài hát được xem nhiều</h2></div>
      <c:choose>
        <c:when test="${empty topBaiHat}"><p class="empty-state">Chưa có bài hát để xếp hạng.</p></c:when>
        <c:otherwise>
          <ul class="track-list">
            <c:forEach var="song" items="${topBaiHat}">
              <li><a href="${ctx}/baihat/detail?id=${song.id}">
                <svg class="icon" aria-hidden="true"><use href="${icons}#music"/></svg>
                <span><strong><c:out value="${song.tenBaiHat}"/></strong><small><c:out value="${song.tenNgheSi}"/></small></span>
                <small><c:out value="${song.luotNghe}"/> lượt xem</small>
              </a></li>
            </c:forEach>
          </ul>
        </c:otherwise>
      </c:choose>
    </section>

    <section class="music-section" aria-labelledby="featured-artists-title">
      <div class="section-header">
        <h2 id="featured-artists-title">Nghệ sĩ nổi bật</h2>
        <a href="${ctx}/nghesi">Xem tất cả <svg class="icon" aria-hidden="true"><use href="${icons}#arrow"/></svg></a>
      </div>
      <c:choose>
        <c:when test="${empty nghesiNoiBat}"><p class="empty-state">Thư viện chưa có nghệ sĩ.</p></c:when>
        <c:otherwise>
          <div class="music-grid">
            <c:forEach var="artist" items="${nghesiNoiBat}" varStatus="i">
              <a class="music-card-link" href="${ctx}/nghesi/detail?id=${artist.id}">
                <div class="music-art tone-${i.index mod 4}" aria-hidden="true"><c:out value="${fn:toUpperCase(fn:substring(artist.tenNgheSi, 0, 1))}"/></div>
                <h3><c:out value="${artist.tenNgheSi}"/></h3>
                <c:if test="${not empty artist.quocGia}"><p><c:out value="${artist.quocGia}"/></p></c:if>
              </a>
            </c:forEach>
          </div>
        </c:otherwise>
      </c:choose>
    </section>
  </c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>