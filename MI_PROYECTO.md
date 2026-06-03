# Mi Experiencia Desarrollando la Landing Page de Netflix

¡Hola! En este documento quiero compartirles cómo fue el proceso de creación de este proyecto y las herramientas que elegí para darle vida. Mi objetivo principal no era solo hacer un "clon", sino capturar esa sensación premium y cinematográfica que tiene Netflix, cuidando cada detalle visual y técnico.

## 🛠️ ¿Qué herramientas usé y por qué?

Para este desarrollo, me apoyé en varias joyas del ecosistema de Flutter que me permitieron lograr un acabado profesional:

*   **Google Fonts (Aclonica & Poppins):** Para los títulos y el logo, usé la fuente **Aclonica**, que tiene esa personalidad audaz que buscaba. Para el contenido, **Poppins** fue mi elección por su limpieza y modernidad.
*   **Flutter Animate:** Quería que la página "despertara" al cargar. Implementé efectos de *FadeIn* y *Slide* en la sección Hero para darle ese dinamismo sutil pero elegante.
*   **Cached Network Image:** Como las imágenes vienen de internet, usé esta herramienta para que, una vez cargadas, se guarden en el dispositivo. Así, la navegación es instantánea la segunda vez que entras.
*   **Shimmer:** Nada se ve más feo que una imagen que tarda en cargar y deja un hueco blanco. Añadí efectos de esqueleto (shimmer) para que el usuario sepa que el contenido está en camino de forma elegante.

## ✨ Lo más relevante de mi proyecto

Lo que más me enorgullece de este trabajo son los detalles que quizás no se ven a simple vista, pero que hacen que la experiencia sea fluida:

1.  **Diseño 100% Responsivo:** No importa si abres la página en un iPhone pequeño o en un monitor gigante de 4K, el diseño se ajusta solo. Usé widgets como `LayoutBuilder` y `MediaQuery` para que los elementos se reorganicen sin romperse.
2.  **Sección de FAQ con Animaciones Inteligentes:** Corregí errores de renderizado comunes en las animaciones de expansión para que el despliegue de las preguntas sea suave y no genere saltos bruscos.
3.  **Sistema de Ranking:** Recreé la famosa numeración gigante de Netflix en la sección Trending, lo cual fue un reto interesante de diseño con Stack y sombras.
4.  **Footer Estilizado:** Me aseguré de que los links del footer estuvieran perfectamente agrupados y con el espaciado correcto, tal cual se ve en la web oficial.

## 🚀 Conclusión

Este proyecto fue una oportunidad increíble para demostrar cómo Flutter puede manejar diseños web de alta fidelidad. Me enfoqué en que el código fuera limpio y escalable, separando todo por secciones y componentes reutilizables. ¡Espero que les guste tanto como a mí me gustó programarlo!
