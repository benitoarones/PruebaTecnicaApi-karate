Automatización Backend - Karate DSL
Este proyecto contiene la automatización de pruebas para la API de ServeRest, cubriendo el mantenimiento completo de usuarios.

Requisitos Previos
Java JDK 11 o superior.

Apache Maven instalado y configurado.

Instalación
Abrir la terminal en la raíz de esta carpeta.

Compilar el proyecto y descargar las dependencias de Maven:
mvn clean install

Ejecución de Tests
Para ejecutar todos los escenarios de prueba de la API:
mvn test

Generación de Reportes
Karate genera automáticamente un reporte detallado al finalizar cada ejecución. Puedes encontrarlo en la siguiente ruta:

target/karate-reports/karate-summary.html

Para verlo, haz clic derecho sobre el archivo y selecciona Open in Browser.

Estructura del Proyecto
src/test/java/users/: Contiene los archivos .feature con la lógica de las pruebas de API.

karate-config.js: Configuración global del entorno y variables (baseUrl).

pom.xml: Archivo de configuración de Maven y dependencias del proyecto.