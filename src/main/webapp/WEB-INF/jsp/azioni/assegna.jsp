<!DOCTYPE html>
<html lang="it">
<head>
	<meta content="width=device-width, initial-scale=1.0" name="viewport">
	<meta content="" name="keywords">
	<meta content="" name="description">
	<title>Assegna Azione Correttiva</title>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

	<!-- Favicon -->
	<link href="img/favicon.ico" rel="icon">

	<!-- Google Web Fonts -->
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Heebo:wght@400;500;600;700&display=swap" rel="stylesheet">
	
	<!-- Icon Font Stylesheet -->
	<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
	<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

	<!-- Libraries Stylesheet -->
	<link href="/lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
	<link href="/lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />

	<!-- Customized Bootstrap Stylesheet -->
	<link href="/css/bootstrap.min.css" rel="stylesheet">

	<!-- Template Stylesheet -->
	<link href="/css/style.css" rel="stylesheet">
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
			 <div class="col-sm-12 col-xl-6">
				<div class="bg-light rounded h-100 p-4">
					<h6 class="mb-4">Basic Form</h6>
					<form:form action="visualizzaTutte">
						<div class="mb-3">
							<form:label path="nc" class="form-label">Non Conformita</form:label>
							<form:input class="form-control" path="nc"/>
						</div>
						<div class="mb-3">
							<form:label path="dataInizio" class="form-label">data inizio</form:label>
							<form:input type="date" class="form-control" path="dataInizio" />
						</div>
						<div class="mb-3">
							<form:label path="descrizione" class="form-label">descrizione</form:label>
							<form:input class="form-control" path="descrizione"/>
						</div>
						<div class="mb-3">
							<form:label path="tipo" class="form-label">tipo</form:label>
							<form:input class="form-control" path="tipo"/>
						</div>
						<div class="mb-3">
							<form:label path="utenti" class="form-label">utenti</form:label>
							<form:select class="form-control" id="utenti" path="utenti" items="utenti"></form:select>
						</div>
						<button type="submit" class="btn btn-primary">invia Segnalazione</button>
					</form:form>
				</div>
			</div> 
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