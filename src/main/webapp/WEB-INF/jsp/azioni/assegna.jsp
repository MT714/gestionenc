<!DOCTYPE html>
<html lang="it">

<head>
    <title>Assegna Azione Correttiva</title>
    <jsp:include page="../tiles/head.jsp" />
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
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
            <!-- Form Start-->
            <div class="col-sm-12 col-xl-6">
                <div class="bg-light rounded h-100 p-4">
                    <h6 class="mb-4">Basic Form</h6>
                    <form:form method="post" action="visualizzaTutte">
                        <div class="mb-3">
                            <form:label path="nc" class="form-label">Non Conformita</form:label>
                            <form:input class="form-control" path="nc" />
                        </div>
                        <div class="mb-3">
                            <form:label path="dataInizio" class="form-label">data inizio</form:label>
                            <form:input type="date" class="form-control" path="dataInizio" />
                        </div>
                        <div class="mb-3">
                            <form:label path="descrizione" class="form-label">descrizione</form:label>
                            <form:input class="form-control" path="descrizione" />
                        </div>
                        <div class="mb-3">
                            <form:label path="tipo" class="form-label">tipo</form:label>
                            <form:input class="form-control" path="tipo" />
                        </div>
                        <div class="mb-3">
                            <form:label path="utenti" class="form-label">utenti</form:label>
                            <form:select class="form-control" id="utenti" path="utenti" items="utenti"></form:select>
                        </div>
                        <button type="submit" class="btn btn-primary">invia Segnalazione</button>
                    </form:form>
                </div>
            </div>
            <!-- Form End -->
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