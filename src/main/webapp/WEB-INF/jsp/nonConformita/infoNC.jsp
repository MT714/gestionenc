<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
        <jsp:include page="../layout/pre-content.jsp;" />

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
                            <p class="mb-2">Codice</p>
                            <h6 class="mb-0">${nc.codice}</h6>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">Descrizione</p>
                            <h6 class="mb-0">${nc.descrizione}</h6>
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
                            <p class="mb-2">Stato</p>
                            <h6 class="mb-0">${nc.stato}</h6>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">dataSegnalazione</p>
                            <h6 class="mb-0">${nc.dataSegnalazione}</h6>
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
                            <p class="mb-2">dataFineAnalisi</p>
                            <h6 class="mb-0">${nc.dataFineAnalisi}</h6>
                        </div>
                    </div>
                </div>

                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">risultatoAnalisi</p>
                            <h6 class="mb-0">${nc.risultatoAnalisi}</h6>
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
                            <p class="mb-2">lotto</p>
                            <h6 class="mb-0">${nc.lotto}</h6>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <div class="ms-3">
                            <p class="mb-2">utente</p>
                            <h6 class="mb-0">${nc.utente}</h6>
                        </div>
                    </div>
                </div>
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
                <!--DIV VUOTI PER LA GRAFICA-->
                <div class="col-sm-6 col-xl-3">
                    <div>
                        <div>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <a href="modifica" class="btn btn-info m-2">Modifica</a>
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
            </div>
        </div>
        <!-- Form End -->

        <jsp:include page="../layout/post-content.jsp;" />