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
                    <div class="bg-light rounded d-flex align-items-center justify-content-between p-4">
                        <a href="nuovaAC" class="btn btn-info m-2">Nuova Azione</a>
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
        <div class="container-fluid pt-4 px-4">
            <div class="row g-4">
                <div class="col-12">
                    <div class="bg-light rounded h-100 p-4">
                        <h6 class="mb-4">Tabella Non Conformita Reparto: Stato SEGNALAZIONE</h6>
                        <div>
                            <table class="table table-responsive">
                                <thead>
                                    <tr>
                                        <th>Codice Azione</th>
                                        <th>Data Inizio</th>
                                        <th>Data Fine</th>
                                        <th>Tipo</th>
                                        <th></th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${nc.azioni}" var="a">
                                        </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td>${a.codice}</td>
                                                <td style="min-width:100px;">${a.dataInizio}</td>
                                                <td style="min-width:100px;">${a.dataFine}</td>
                                                <td>${a.tipo}</td>
                                                <td><a href="/azioni/${a.codice}/info" class="btn btn-info m-2">INFO</a></td>
                                            </tr>
                                    </c:forEach>
                                    </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Form End -->

        <jsp:include page="../layout/post-content.jsp;" />