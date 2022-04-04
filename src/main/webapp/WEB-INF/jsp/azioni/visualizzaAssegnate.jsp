<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

    <jsp:include page="../layout/pre-content.jsp;" />

    <!-- Table Start -->
    <div class="container-fluid pt-4 px-4">
        <h2>Tabella Azioni Assegnate</h2>
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <div>
                        <table class="table table-responsive">
                            <thead>
                                <tr>
                                    <th>Codice</th>
                                    <th>NC</th>
                                    <th>Data Inizio</th>
                                    <th>Data Fine</th>
                                    <th>Descrizione</th>
                                    <th>Risultato</th>
                                    <th>Tipo</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${azioniSvolgimento}" var="a">
                                    <tr>
                                        <td class="text-center">${a.codice}</td>
                                        <td class="text-center">${a.nc}</td>
                                        <td style="min-width:100px;">${a.dataInizio}</td>
                                        <td style="min-width:100px;">${a.dataFine}</td>
                                        <td>${a.descrizione}</td>
                                        <td>${a.risultato}</td>
                                        <td>${a.tipo}</td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
        <br/>
        <h2>Tabella Azioni Concluse</h2>
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <div>
                        <table class="table table-responsive">
                            <thead>
                                <tr>
                                    <th>Codice</th>
                                    <th>NC</th>
                                    <th>Data Inizio</th>
                                    <th>Data Fine</th>
                                    <th>Descrizione</th>
                                    <th>Risultato</th>
                                    <th>Tipo</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${azioniConcluse}" var="a">
                                    <tr>
                                        <td class="text-center">${a.codice}</td>
                                        <td class="text-center">${a.nc}</td>
                                        <td style="min-width:100px;">${a.dataInizio}</td>
                                        <td style="min-width:100px;">${a.dataFine}</td>
                                        <td>${a.descrizione}</td>
                                        <td>${a.risultato}</td>
                                        <td>${a.tipo}</td>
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