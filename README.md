# 🧶 Artesanías Andinas - Clean Architecture (Flutter)

## 📌 Descripción del Proyecto

Aplicación móvil desarrollada en Flutter que permite visualizar productos artesanales andinos, aplicando principios de **Arquitectura Limpia (Clean Architecture)**.

El sistema permite:

* Listar productos
* Ver detalles
* Filtrar por categorías
* Buscar productos
* Mostrar imágenes

La aplicación funciona sin backend, utilizando un **repositorio mock** que simula los datos.

---

## 🏗️ Arquitectura Implementada

Se utilizó **Clean Architecture**, separando el proyecto en tres capas principales:

### 🔹 Domain

Contiene la lógica de negocio:

* Entidades (`ProductEntity`)
* Contratos (`ProductRepository`)

### 🔹 Data

Encargada de manejar los datos:

* DTO (`ProductModel`)
* Repositorio Mock (simulación de datos)

### 🔹 Presentation

Interfaz de usuario:

* Pantallas
* Widgets
* Controladores

---

## ⚙️ Tecnologías Utilizadas

* Flutter
* Dart
* Riverpod (gestión de estado)
* Get_it (inyección de dependencias)
* Clean Architecture
* Testing (flutter test)

---

## 🔄 Funcionamiento del Sistema

El flujo del sistema es el siguiente:

```
UI → Controller → Repository → Mock → Datos → UI
```

1. La interfaz solicita datos
2. El controlador accede al repositorio
3. El repositorio mock devuelve datos simulados
4. Los datos se convierten en entidades
5. Se muestran en pantalla

---

## 🔧 Cambios Implementados

Durante el desarrollo se realizaron los siguientes cambios:

* ✔ Implementación del contrato del repositorio (Domain)
* ✔ Creación de la entidad con reglas de negocio
* ✔ Desarrollo del DTO con:

  * Serialización (`fromJson`)
  * Deserialización
  * Conversión a entidad (`toEntity`)
* ✔ Implementación del repositorio mock (sin backend)
* ✔ Configuración de inyección de dependencias con `get_it`
* ✔ Integración de Riverpod para manejo de estado
* ✔ Corrección de errores entre String y Enum (`ProductCategory`)
* ✔ Implementación de filtrado por categoría
* ✔ Implementación de búsqueda de productos
* ✔ Agregado de imágenes mediante URLs
* ✔ Corrección de errores en UI (widgets y páginas)
* ✔ Ejecución y validación con pruebas unitarias

---

## 🧪 Pruebas

Se implementaron pruebas unitarias para validar:

* DTO
* Entity
* Repository Mock

Ejecutar pruebas:

```
flutter test
```

---

## 📱 Características de la Aplicación

* 📦 Lista de productos
* 🔍 Búsqueda por nombre
* 🏷️ Filtro por categoría
* 🖼️ Imágenes dinámicas
* 📄 Vista de detalle
* ⚡ Funcionamiento sin internet

---

## 🚀 Ejecución del Proyecto

1. Clonar repositorio:

```
git clone https://github.com/TU_USUARIO/TU_REPO.git
```

2. Instalar dependencias:

```
flutter pub get
```

3. Ejecutar:

```
flutter run
```

---

## 👨‍💻 Autor

**Grupo Flutter**

---

## 🎯 Conclusión

Este proyecto demuestra la correcta aplicación de arquitectura limpia en Flutter, logrando un sistema desacoplado, escalable y mantenible, preparado para futuras integraciones con backend real.

---
