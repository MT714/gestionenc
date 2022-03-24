<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

        <jsp:include page="../layout/pre-title.jsp;" />
        <title>Visualizza Utenti</title>
        <jsp:include page="../layout/pre-content.jsp;" />
        <!--FORM UTENTE-->

        <jsp:include page="../layout/post-content.jsp;" />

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

        <jsp:include page="../layout/post-content.jsp;" />