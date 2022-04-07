<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <jsp:include page="../layout/pre-content.jsp;" />

    <!-- Table Start -->
    <div class="container-fluid pt-4 px-4">
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <h6 class="mb-4">Tabella Non Conformita Reparto: Stato SEGNALAZIONE</h6>
                    <div>
                        <table class="table table-responsive">
                            <thead>
                                <tr>
                                    <th>NC</th>
                                    <th>Descrizione</th>
                                    <th>Data Segnalazione</th>
                                    <th>Data Fine Analisi</th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${segnalazioni}" var="a">
                                    <tr>
                                        <td class="text-center">${a.codice}</td>
                                        <td>${a.descrizione}</td>
                                        <td style="min-width:100px;">${a.dataSegnalazione}</td>
                                        <td style="min-width:100px;">${a.dataFineAnalisi}</td>

                                        <td>
                                            <a href="${a.codice}/info" class="btn btn-info m-2">INFO</a>
                                        </td>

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
    <!-- Table Start -->
    <div class="container-fluid pt-4 px-4">
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <h6 class="mb-4">Tabella Non Conformita Reparto: Stato APERTE</h6>
                    <div>
                        <table class="table table-responsive">
                            <thead>
                                <tr>
                                    <th>NC</th>
                                    <th>Descrizione</th>
                                    <th>Data Segnalazione</th>
                                    <th>Data Fine Analisi</th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${aperte}" var="a">
                                    <tr>
                                        <td class="text-center">${a.codice}</td>
                                        <td>${a.descrizione}</td>
                                        <td style="min-width:100px;">${a.dataSegnalazione}</td>
                                        <td style="min-width:100px;">${a.dataFineAnalisi}</td>

                                        <td>
                                            <a href="${a.codice}/info" class="btn btn-info m-2">INFO</a>
                                        </td>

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
    <!-- Table Start -->
    <div class="container-fluid pt-4 px-4">
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <h6 class="mb-4">Tabella Non Conformita Reparto: Stato CHIUSE</h6>
                    <div>
                        <table class="table table-responsive">
                            <thead>
                                <tr>
                                    <th>NC</th>
                                    <th>Descrizione</th>
                                    <th>Data Segnalazione</th>
                                    <th>Data Fine Analisi</th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${chiuse}" var="a">
                                    <tr>
                                        <td class="text-center">${a.codice}</td>
                                        <td>${a.descrizione}</td>
                                        <td style="min-width:100px;">${a.dataSegnalazione}</td>
                                        <td style="min-width:100px;">${a.dataFineAnalisi}</td>

                                        <td>
                                            <a href="${a.codice}/info" class="btn btn-info m-2">INFO</a>
                                        </td>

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
    <!-- Table Start -->
    <div class="container-fluid pt-4 px-4">
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <h6 class="mb-4">Tabella Non Conformita Reparto: Stato RIFIUTATE</h6>
                    <div>
                        <table class="table table-responsive">
                            <thead>
                                <tr>
                                    <th>NC</th>
                                    <th>Descrizione</th>
                                    <th>Data Segnalazione</th>
                                    <th>Data Fine Analisi</th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${rifiutate}" var="a">
                                    <tr>
                                        <td class="text-center">${a.codice}</td>
                                        <td>${a.descrizione}</td>
                                        <td style="min-width:100px;">${a.dataSegnalazione}</td>
                                        <td style="min-width:100px;">${a.dataFineAnalisi}</td>

                                        <td>
                                            <a href="${a.codice}/info" class="btn btn-info m-2">INFO</a>
                                        </td>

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
    <jsp:include page="../layout/post-content.jsp;" />