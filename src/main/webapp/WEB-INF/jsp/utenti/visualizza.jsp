<!DOCTYPE html>
<html lang="it">

<head>

    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <title>Visualizza Utenti</title>
        <jsp:include page="../tiles/head.jsp" />

</head>

<body>

    <div class="container-xxl position-relative bg-white d-flex p-0">
        <!-- Spinner Start -->
        <jsp:include page="../tiles/spinner.jsp" />
        <!-- Spinner End -->


        <!-- Sidebar Start -->
        <jsp:include page="../tiles/sidebar.jsp" />
        <!-- Sidebar End -->


        <!-- Content Start -->
        <div class="content">
            <!-- Navbar Start -->
            <jsp:include page="../tiles/navbar.jsp" />
            <!-- Navbar End -->

            <!-- Table Start -->
            <div class="container-fluid pt-4 px-4">
                <div class="row g-4 justify-content-center">
                    <div class="col-12">
                        <div class="bg-light rounded h-100 p-4">
                            <h6 class="mb-4">Tabella Utenti</h6>
                            <div>
                                <table class="table table-responsive">
                                    <thead>
                                        <tr>
                                            <th>User</th>
                                            <th>Email</th>
                                            <th>Nome</th>
                                            <th>Cognome</th>
                                            <th>Codice Fiscale</th>
                                            <th>Data Nascita</th>
                                            <c:forEach items="${ut}" var="a">
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>${a.user}</td>
                                            <td>${a.email}</td>
                                            <td>${a.nome}</td>
                                            <td>${a.cognome}</td>
                                            <td>${a.cf}</td>
                                            <td style="min-width:100px;">${a.dataNascita}</td>
                                        </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Table End -->

            <button onclick="location.href='../supervisore/menu'">Torna al menu</button>


            <!-- Footer Start -->
            <jsp:include page="../tiles/footer.jsp" />
            <!-- Footer End -->
        </div>
        <!-- Content End -->

        <!-- Back to Top -->
        <a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i class="bi bi-arrow-up"></i></a>
    </div>

    <!-- JavaScript Libraries -->
    <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/lib/chart/chart.min.js"></script>
    <script src="/lib/easing/easing.min.js"></script>
    <script src="/lib/waypoints/waypoints.min.js"></script>
    <script src="/lib/owlcarousel/owl.carousel.min.js"></script>
    <script src="/lib/tempusdominus/js/moment.min.js"></script>
    <script src="/lib/tempusdominus/js/moment-timezone.min.js"></script>
    <script src="/lib/tempusdominus/js/tempusdominus-bootstrap-4.min.js"></script>

    <!-- Template Javascript -->
    <script src="/js/main.js"></script>

</body>

</html>