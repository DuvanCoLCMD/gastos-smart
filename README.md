
# GastosSmart

## Información del proyecto

- **Autor:** Duvan Felipe Ardila Losada
- **Institución:** Fundación Universitaria María Cano
- **Programa:** Ingeniería de Software
- **Asignatura:** Desarrollo de aplicaciones para dispositivos móviles
- **Tipo de trabajo:** Individual

## 1. Descripción del problema

Muchas personas realizan gastos diariamente y no llevan un control adecuado de su dinero. Esto dificulta conocer cuánto gastan y en qué actividades utilizan sus recursos.

GastosSmart es una aplicación móvil desarrollada en Flutter que permite registrar, consultar y eliminar gastos personales. También permite convertir cantidades de pesos colombianos a otras monedas utilizando una API externa.

## 2. Objetivo

Desarrollar una aplicación móvil que facilite el control de los gastos personales mediante el almacenamiento local de información y la consulta de tasas de cambio por Internet.

## 3. Usuarios

La aplicación está dirigida a estudiantes, trabajadores y personas que desean llevar un control sencillo de sus gastos diarios.

## 4. Alcance del proyecto

La aplicación permite:

- Registrar gastos personales.
- Asignar una categoría a cada gasto.
- Consultar el historial de gastos.
- Eliminar gastos registrados.
- Visualizar el total de dinero gastado.
- Guardar información de forma permanente en el dispositivo.
- Convertir pesos colombianos a otras monedas.
- Manejar errores de conexión y realizar reintentos.

La aplicación no requiere registro de usuarios ni conexión a una base de datos externa.

## 5. Bocetos de la aplicación

Se realizó un boceto manual para documentar la distribución de los elementos y las funcionalidades de las cuatro pantallas.

![Bocetos de GastosSmart](docs/diseno/bocetos.png)

## 6. Capturas de funcionamiento

### Pantalla principal

Muestra el total de gastos registrados y permite acceder a las demás funcionalidades.

![Inicio](docs/capturas/inicio.png)

### Registrar gasto

Permite ingresar la descripción, el valor y la categoría de un gasto.

![Registro](docs/capturas/registro.png)

### Historial de gastos

Muestra los gastos registrados y permite eliminarlos.

![Historial](docs/capturas/historial.png)

### Conversor de monedas

Permite convertir pesos colombianos a otras monedas mediante tasas de cambio obtenidas de una API.

![Conversor](docs/capturas/conversor.png)

### Manejo de errores

Cuando no existe conexión a Internet o falla la consulta, la aplicación muestra un mensaje de error y permite reintentar la solicitud.

![Error de conexión](docs/capturas/error_api.png)

## 7. Navegación entre pantallas

La aplicación cuenta con cuatro pantallas conectadas mediante Navigator de Flutter.

![Diagrama de navegación](docs/diseno/navegacion.png)

Se utiliza Navigator.push para abrir nuevas pantallas y Navigator.pop para regresar a la pantalla anterior.

La transferencia de información se realiza de la siguiente manera:

- Registrar gasto devuelve un objeto Gasto a la pantalla principal.
- La pantalla principal comparte la lista de gastos con el historial.
- El historial permite eliminar gastos y actualizar la información.
- La pantalla principal envía el total de gastos al conversor de monedas.

## 8. Funcionamiento de la aplicación

1. El usuario abre GastosSmart.
2. La aplicación carga los gastos almacenados anteriormente.
3. El usuario selecciona la opción Registrar gasto.
4. Ingresa la descripción, el valor y la categoría.
5. La aplicación valida los datos ingresados.
6. El gasto se guarda y se actualiza el total.
7. El usuario puede consultar o eliminar gastos desde el historial.
8. También puede acceder al conversor de monedas.
9. La aplicación consulta las tasas de cambio mediante una API REST.
10. Se muestra el resultado de la conversión.

## 9. Modelo de datos

Se utiliza una clase llamada Gasto para representar la información de cada gasto.

| Dato | Tipo | Descripción |
|---|---|---|
| Descripción | String | Nombre o descripción del gasto |
| Valor | double | Cantidad de dinero gastado |
| Categoría | String | Clasificación del gasto |

También se utiliza la clase TasaCambio para representar la información recibida desde la API.

| Dato | Tipo | Descripción |
|---|---|---|
| monedaBase | String | Moneda utilizada como base |
| tasas | Map | Tasas de cambio disponibles |

## 10. Persistencia de datos

Los gastos se almacenan localmente mediante un archivo JSON.

Para acceder al directorio de almacenamiento de la aplicación se utiliza la dependencia path_provider.

Se eligió JSON porque es un formato sencillo, fácil de interpretar y adecuado para almacenar pequeñas cantidades de información sin utilizar una base de datos.

Cuando la aplicación se cierra y se vuelve a abrir, los gastos registrados permanecen guardados.

## 11. Consumo de API REST

La aplicación utiliza ExchangeRate-API para consultar tasas de cambio.

- Nombre: ExchangeRate-API
- Sitio web: https://www.exchangerate-api.com/
- Método HTTP: GET
- Formato de respuesta: JSON
- Moneda base: COP

Endpoint utilizado:

https://open.er-api.com/v6/latest/COP

Ejemplo simplificado de respuesta con valores ilustrativos:

```json
{
  "result": "success",
  "base_code": "COP",
  "rates": {
    "COP": 1,
    "USD": 0.00025,
    "EUR": 0.00023,
    "MXN": 0.005,
    "BRL": 0.0014
  }
}
```

La aplicación obtiene las tasas de cambio y realiza la conversión multiplicando la cantidad ingresada por la tasa de la moneda seleccionada.

Se implementaron los siguientes estados:

- Cargando información.
- Consulta exitosa.
- Error de conexión.
- Tiempo de espera máximo de 15 segundos.
- Botón para reintentar la consulta.

## 12. Tecnologías utilizadas

- Flutter.
- Dart.
- Visual Studio Code.
- Android Studio.
- Emulador Android Pixel 6.
- Git.
- GitHub.
- JSON.
- API REST.

## 13. Dependencias utilizadas

| Dependencia | Función |
|---|---|
| http | Realizar solicitudes HTTP a la API |
| path_provider | Obtener el directorio de almacenamiento local |

Las dependencias del proyecto se encuentran en el archivo pubspec.yaml.

## 14. Organización del proyecto

- lib/main.dart: pantalla principal y ejecución de la aplicación.
- lib/models/: modelos de datos.
- lib/services/: almacenamiento local y consumo de API.
- Carpeta de pantallas dentro de lib/: interfaces de la aplicación.
- docs/capturas/: evidencias de funcionamiento.
- docs/diseno/: bocetos y diagrama de navegación.
- pubspec.yaml: configuración y dependencias.
- .gitignore: archivos excluidos del repositorio.

## 15. Instalación y ejecución

### Requisitos

- Flutter SDK.
- Git.
- Android Studio.
- Emulador Android o dispositivo físico.
- Visual Studio Code o un editor compatible.

### Clonar el repositorio

```bash
git clone https://github.com/DuvanCoLCMD/gastos-smart.git
```

### Entrar al proyecto

```bash
cd gastos-smart
```

### Instalar las dependencias

```bash
flutter pub get
```

### Verificar los dispositivos disponibles

```bash
flutter devices
```

### Ejecutar la aplicación

```bash
flutter run
```

### Analizar el código

```bash
flutter analyze
```

## 16. Pruebas de funcionamiento

Durante el desarrollo se realizaron pruebas de:

- Registro de gastos.
- Consulta del historial.
- Eliminación de gastos.
- Navegación entre pantallas.
- Almacenamiento local.
- Conversión de monedas.
- Manejo de errores de conexión.
- Reintento de consultas a la API.

La aplicación fue ejecutada en un emulador Android Pixel 6.

## 17. Limitaciones

- Los gastos se almacenan únicamente en el dispositivo.
- No existe sincronización entre diferentes dispositivos.
- El conversor necesita conexión a Internet para consultar las tasas.
- No cuenta con autenticación de usuarios.

## 18. Mejoras futuras

- Agregar gráficos estadísticos de gastos.
- Implementar presupuestos mensuales.
- Agregar filtros por fechas y categorías.
- Permitir exportar los gastos a CSV.
- Implementar copias de seguridad.
- Mejorar el diseño de la interfaz.

## 19. Fuentes consultadas y herramientas de apoyo

- Documentación oficial de Flutter: https://docs.flutter.dev/
- Documentación de Dart: https://dart.dev/
- Paquete http: https://pub.dev/packages/http
- Paquete path_provider: https://pub.dev/packages/path_provider
- ExchangeRate-API: https://www.exchangerate-api.com/
- Documentación de GitHub: https://docs.github.com/
- ChatGPT: herramienta de apoyo para la generación y explicación de código, solución de errores, documentación y elaboración del diagrama de navegación.

## 20. Video de presentación

Enlace pendiente de agregar después de la grabación.

---

Proyecto académico desarrollado para la Fundación Universitaria María Cano.
