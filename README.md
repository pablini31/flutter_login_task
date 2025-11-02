# Flutter Login & Task Manager 📱

Una aplicación Flutter completa que integra **Supabase** para autenticación, gestión de perfiles y administración de tareas.

## 🚀 Características

- 🔐 **Autenticación sin contraseñas** con Magic Links
- 👤 **Gestión de perfil completa** - Username, website y avatar
- ✅ **Sistema de tareas** - Crear, editar, completar y eliminar
- 📸 **Upload de avatares** - Subir y gestionar fotos de perfil
- 🎨 **Interfaz moderna** - Tema oscuro con colores verdes
- 📱 **Multiplataforma** - Android, iOS y Web
- 🔒 **Seguridad RLS** - Row Level Security en Supabase

## 🛠️ Tecnologías

- **Flutter** - Framework de desarrollo multiplataforma
- **Supabase** - Backend as a Service (BaaS)
- **PostgreSQL** - Base de datos relacional
- **Supabase Auth** - Sistema de autenticación
- **Supabase Storage** - Almacenamiento de archivos

## 📁 Estructura del Proyecto

```
lib/
├── components/
│   └── avatar.dart              # Componente reutilizable de avatar
├── config/
│   └── supabase_config.dart     # Configuración de Supabase
├── features/
│   └── tasks/
│       ├── data/
│       ├── domain/
│       └── presentation/        # Páginas y providers de tareas
├── pages/
│   ├── login_page.dart          # Página de autenticación
│   └── account_page.dart        # Página de gestión de perfil
└── main.dart                    # Punto de entrada
```

## ⚙️ Configuración

### 1. Clonar el repositorio
```bash
git clone https://github.com/pablini31/flutter_login_task.git
cd flutter_login_task
```

### 2. Instalar dependencias
```bash
flutter pub get
```

### 3. Configurar Supabase
1. Crea un proyecto en [Supabase](https://supabase.com)
2. Ejecuta el script SQL `arreglar_tasks.sql` en el SQL Editor
3. Crea un bucket `avatars` en Storage (público)
4. Actualiza las credenciales en `lib/config/supabase_config.dart`

### 4. Ejecutar la aplicación
```bash
# Android
flutter run -d android

# Web
flutter run -d chrome

# iOS
flutter run -d ios
```

## 🗄️ Base de Datos

### Tablas principales:
- **profiles** - Información de usuarios (username, website, avatar)
- **tasks** - Sistema de tareas con RLS

### Configuración automática:
- Row Level Security (RLS) habilitado
- Políticas de seguridad configuradas
- Triggers para timestamps automáticos

## 🔐 Autenticación

- **Magic Links** - Login sin contraseñas vía email
- **Gestión de sesiones** - Automática con Supabase Auth
- **Navegación condicional** - Basada en estado de autenticación

## ✅ Funcionalidades de Tareas

- ➕ Crear nuevas tareas
- ✏️ Editar tareas existentes
- ✅ Marcar como completadas
- 🗑️ Eliminar tareas
- 📊 Vista organizada por estado

## 👤 Gestión de Perfil

- 📝 Editar username y website
- 🖼️ Subir y cambiar avatar
- 💾 Actualización automática en tiempo real
- 🔒 Datos seguros con RLS

## 🎨 Interfaz

- **Tema oscuro** moderno y elegante
- **Colores verdes** como acento principal
- **Responsive design** para todos los dispositivos
- **Animaciones fluidas** y feedback visual

## 📱 Capturas de Pantalla

*[Aquí puedes agregar capturas de pantalla de tu app]*

## 🤝 Contribuir

1. Fork el proyecto
2. Crea una rama (`git checkout -b feature/nueva-funcionalidad`)
3. Commit tus cambios (`git commit -m 'Agregar nueva funcionalidad'`)
4. Push a la rama (`git push origin feature/nueva-funcionalidad`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT - ver [LICENSE](LICENSE) para más detalles.

## 👨‍💻 Autor

**Pablo** - [pablini31](https://github.com/pablini31)

---

⭐ ¡Dale una estrella si te gustó el proyecto!