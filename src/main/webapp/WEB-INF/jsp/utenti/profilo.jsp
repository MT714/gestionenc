<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

    <jsp:include page="../layout/pre-title.jsp;" />
    <title>Profilo</title>
    <jsp:include page="../layout/pre-content.jsp;" />
    <!-- Form Start-->
    <div class="container-fluid pt-4 px-4">
        <div class="row g-4">
            <!--DIV VUOTI PER LA GRAFICA-->
            <div class="col-sm-6 col-xl-3">
                <div>
                    <div>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-xl-3">
                <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                    <div class="ms-3">
                        <p class="mb-2">Nome</p>
                        <h6 class="mb-0">${utente.nome}</h6>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-xl-3">
                <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                    <div class="ms-3">
                        <p class="mb-2">Cognome</p>
                        <h6 class="mb-0">${utente.cognome}</h6>
                    </div>
                </div>
            </div>
             <!--DIV VUOTI PER LA GRAFICA-->
             <div class="col-sm-6 col-xl-3">
                <div>
                    <div>
                    </div>
                </div>
            </div>
            <!--DIV VUOTI PER LA GRAFICA-->
            <div class="col-sm-6 col-xl-3">
                <div>
                    <div>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-xl-3">
                <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                    <div class="ms-3">
                        <p class="mb-2">Data Nascita</p>
                        <h6 class="mb-0">${utente.dataNascita}</h6>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">CF</p>
                            <h6 class="mb-0">${utente.cf}</h6>
                        </div>
                    </div>
                </div>
            <!--DIV VUOTI PER LA GRAFICA-->
            <div class="col-sm-6 col-xl-3">
                <div>
                    <div>
                    </div>
                </div>
            </div>
        <!--DIV VUOTI PER LA GRAFICA-->
            <div class="col-sm-6 col-xl-3">
                <div>
                    <div>
                    </div>
                </div>
            </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">email</p>
                            <h6 class="mb-0">${utente.email}</h6>
                        </div>
                    </div>
                </div>

                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">reparto</p>
                            <h6 class="mb-0">${utente.reparto.nome}</h6>
                        </div>
                    </div>
                </div>
        </div>
    </div>
        <!-- Form End -->
    <jsp:include page="../layout/post-content.jsp;" />