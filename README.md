# Netflix Design Landing Page

Una Landing Page premium, moderna y responsiva inspirada visualmente en Netflix, desarrollada íntegramente en **Flutter** para Web, Tablet y Mobile.

## 📸 Vista Previa
El proyecto recrea la experiencia visual cinematográfica de Netflix, incluyendo la Hero Section, carruseles de tendencias con ranking numérico, grid de beneficios, sección de FAQ expandible y un footer detallado.

## 🚀 Características Principales

- **Diseño Responsivo:** Adaptación fluida a cualquier resolución de pantalla.
- **Tipografía Personalizada:** Uso de las fuentes *Aclonica* para títulos y *Poppins* para cuerpo de texto mediante Google Fonts.
- **Animaciones Premium:** Transiciones suaves de entrada y efectos de hover interactivos.
- **Consumo de Datos:** Preparado para conectar con la API de TMDB (The Movie Database).
- **Optimización de Imágenes:** Carga eficiente mediante caché y efectos de skeleton loading (shimmer).
- **Navegación Fluida:** Navbar con efecto de transparencia dinámica basada en el scroll.

## 🛠️ Tecnologías Utilizadas

- **Flutter & Dart**
- **Google Fonts:** Tipografía personalizada.
- **Flutter Animate:** Animaciones de entrada.
- **Cached Network Image:** Gestión eficiente de imágenes remotas.
- **Shimmer:** Efectos de carga profesional.
- **HTTP:** Comunicación con APIs externas.

## 📂 Estructura del Proyecto

```text
lib/
├── core/               # Constantes, temas y configuración global.
├── data/               # Modelos y servicios de API.
├── presentation/       # Capa de UI.
│   ├── pages/          # Pantallas principales.
│   ├── sections/       # Secciones modulares de la landing page.
│   └── widgets/        # Componentes reutilizables.
└── main.dart           # Punto de entrada de la aplicación.
```

## ⚙️ Instalación y Configuración

Sigue estos pasos para clonar y ejecutar el proyecto localmente:

### Requisitos Previos
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (versión estable).
- Navegador compatible (Chrome, Edge, etc.) para visualización Web.

### Pasos
1. **Clona el repositorio:**
   ```bash
   git clone https://github.com/RonaldoMeza/netflix-design.git
   ```
2. **Entra al directorio del proyecto:**
   ```bash
   cd netflix-design
   ```
3. **Instala las dependencias:**
   ```bash
   flutter pub get
   ```
4. **Ejecuta la aplicación:**
   ```bash
   flutter run -d chrome
   ```

## 📝 Notas del Proyecto
Este proyecto fue desarrollado con un enfoque en **Arquitectura Limpia** y **Código Reutilizable**. Se han corregido errores comunes de renderizado en animaciones de tamaño dinámico para asegurar una consola limpia y una experiencia de usuario sin parpadeos.

---
Desarrollado con ❤️ usando Flutter.
