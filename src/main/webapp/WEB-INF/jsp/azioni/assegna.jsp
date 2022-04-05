<%@page contentType="text/html" pageEncoding="UTF-8"%>
    <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

            <jsp:include page="../layout/pre-content.jsp;" />
            <!-- Form Start-->
            <form:form method="POST" modelAttribute="assegnaAzione">
                <form:input type="hidden" value="${codice}" path="codice" id="codice" />
                <div class="col-sm-12 col-xl-6">
                    <div class="bg-light rounded h-100 p-4">
                        <div class="form-floating mb-3">
                            <form method="POST" action="listaReparto">

                                <label for="utenti">utente: </label>
                                <form:input type="text" path="user" id="user" />


                                <input type="submit" class="btn btn-info m-2">Aggiungi</button>
                            </form>
                        </div>
                    </div>
                </div>
                <form:form>
                    <!-- Form End -->
                    <jsp:include page="../layout/post-content.jsp;" />