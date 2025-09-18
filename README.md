# Flutter User Management

Aplicación Flutter que implementa Clean Architecture y principios SOLID para gestión de usuarios.

## 🚀 Información Técnica

- **Flutter**: 3.27.3
- **Dart**: 3.6.8
- **IDE**: VS Code con extensiones Flutter/Dart
- **Arquitectura**: Clean Architecture + SOLID Principles

## 📱 Funcionalidades

- ✅ Crear, editar, eliminar usuarios
- ✅ Gestión de direcciones por usuario
- ✅ Validaciones de datos
- ✅ Almacenamiento local (SharedPreferences)

## 🏗️ Arquitectura

```
lib/
├── domain/          # Lógica de negocio
│   ├── entities/    # Modelos de dominio
│   └── usecases/    # Casos de uso
├── data/            # Capa de datos
│   ├── models/      # Modelos de datos
│   └── repositories/ # Implementación de repositorios
└── presentation/    # Capa de presentación
    ├── screens/     # Pantallas
    └── widgets/     # Widgets reutilizables
```

## 🧪 Testing

- **36 tests** (22 unitarios + 14 widgets)
- **Cobertura**: 73% lógica de negocio
- **Casos de uso**: 100% cubiertos

### Comandos de Testing

```bash
# Ejecutar todos los tests
flutter test

# Con cobertura
flutter test --coverage

# Ver reporte de cobertura
./coverage_report.sh
```

## 🛠️ Ejecución

```bash
# Instalar dependencias
flutter pub get

# Ejecutar aplicación
flutter run

# Ejecutar tests
flutter test
```

## 📋 Principios Aplicados

- **SRP**: Responsabilidad única por clase
- **OCP**: Extensible sin modificación
- **LSP**: Sustitución de Liskov
- **ISP**: Interfaces segregadas
- **DIP**: Inversión de dependencias

## 🎯 Características Destacadas

- Clean Architecture implementada
- Dependency Injection con ServiceLocator
- Manejo de errores con excepciones personalizadas
- Tests unitarios y de widgets
- Validaciones robustas
- UI responsive y moderna