<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<<<<<<< HEAD:src/main/webapp/WEB-INF/jsp/nonConformita/visualizza.jsp
    <jsp:include page="../layout/pre-content.jsp;" />

=======
    <jsp:include page="../layout/pre-title.jsp;" />
    <title>Visualliza NC Reparto</title>
    <jsp:include page="../layout/pre-content.jsp;" />
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20:src/main/webapp/WEB-INF/jsp/nonConformita/visualizzaSegnalazioni.jsp
    <!-- Table Start -->
    <div class="container-fluid pt-4 px-4">
        <div class="row g-4">
            <div class="col-12">
                <div class="bg-light rounded h-100 p-4">
                    <h6 class="mb-4">Tabella Non Conformita Reparto</h6>
                    <div>
                        <table class="table table-responsive">
                            <thead>
                                <tr>
                                    <th>NC</th>
                                    <th>Descrizione</th>
                                    <th>Stato</th>
                                    <th>Data Segnalazione</th>
                                    <th>Data Fine Analisi</th>
<<<<<<< HEAD:src/main/webapp/WEB-INF/jsp/nonConformita/visualizza.jsp
                                    <th>risultato Analisi</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${nc}" var="a">
                                    <tr>
                                        <td>${a.codice}</td>
                                        <td>${a.descrizione}</td>
                                        <td>${a.stato}</td>
                                        <td style="min-width:100px;">${a.dataSegnalazione}</td>
                                        <td style="min-width:100px;">${a.dataFineAnalisi}</td>
                                        <td>${a.risultatoAnalisi}</td>
                                    </tr>
=======
                                    <th>risultatoAnalisi</th>
                                    <th>lotto</th>
                                    <th>utente</th>
                                    <th>azioni</th>
                                    <c:forEach items="${nc}" var="a">
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="text-center">${a.codice}</td>
                                    <td>${a.descrizione}</td>
                                    <td>${a.stato}</td>
                                    <td style="min-width:100px;">${a.dataSegnalazione}</td>
                                    <td style="min-width:100px;">${a.dataFineAnalisi}</td>
                                    <td>${a.risultatoAnalisi}</td>
                                    <td>${a.lotto}</td>
                                    <td>${a.utente}</td>
                                    <td class="text-center">${a.azioni}</td>
                                </tr>
>>>>>>> 1dc5cdd89b852787a2cfb1ca1af3e20310622e20:src/main/webapp/WEB-INF/jsp/nonConformita/visualizzaSegnalazioni.jsp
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