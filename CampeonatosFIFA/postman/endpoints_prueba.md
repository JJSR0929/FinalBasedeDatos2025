# Endpoints para Probar en Postman

Base URL: `http://localhost:8080/api`

## 1. Países

### Listar todos los países
```
GET http://localhost:8080/api/paises/listar
```

### Obtener país por ID
```
GET http://localhost:8080/api/paises/1
```

### Crear país
```
POST http://localhost:8080/api/paises/crear
Content-Type: application/json

{
    "nombre": "Colombia",
    "entidad": "Federación Colombiana de Fútbol"
}
```

### Actualizar país
```
PUT http://localhost:8080/api/paises/actualizar/1
Content-Type: application/json

{
    "nombre": "Qatar",
    "entidad": "Federación de Fútbol de Qatar - Actualizada"
}
```

### Eliminar país
```
DELETE http://localhost:8080/api/paises/eliminar/33
```

---

## 2. Campeonatos

### Listar todos los campeonatos FIFA
```
GET http://localhost:8080/api/campeonatos/listar
```

### Obtener campeonato por ID
```
GET http://localhost:8080/api/campeonatos/1
```

### Crear campeonato
```
POST http://localhost:8080/api/campeonatos/crear
Content-Type: application/json

{
    "nombre": "Copa Mundial de la FIFA Rusia 2018",
    "año": 2018,
    "pais": {
        "id": 1
    }
}
```

### Actualizar campeonato
```
PUT http://localhost:8080/api/campeonatos/actualizar/1
Content-Type: application/json

{
    "nombre": "Copa Mundial de la FIFA Qatar 2022",
    "año": 2022,
    "pais": {
        "id": 1
    }
}
```

---

## 3. Grupos

### Listar todos los grupos
```
GET http://localhost:8080/api/grupos/listar
```

### Listar grupos de un campeonato específico
```
GET http://localhost:8080/api/grupos/listarcampeonato/1
```

### Obtener tabla de posiciones de un grupo
```
GET http://localhost:8080/api/grupos/posiciones/1
```

### Crear grupo
```
POST http://localhost:8080/api/grupos/crear
Content-Type: application/json

{
    "nombre": "A",
    "campeonato": {
        "id": 1
    }
}
```

### Actualizar grupo
```
PUT http://localhost:8080/api/grupos/actualizar/1
Content-Type: application/json

{
    "nombre": "A",
    "campeonato": {
        "id": 1
    }
}
```

---

## 4. Grupo-País (Asignaciones)

### Listar todas las asignaciones
```
GET http://localhost:8080/api/grupopais/listar
```

### Asignar país a grupo
```
POST http://localhost:8080/api/grupopais/crear
Content-Type: application/json

{
    "grupo": {
        "id": 1
    },
    "pais": {
        "id": 1
    }
}
```

### Eliminar asignación
```
DELETE http://localhost:8080/api/grupopais/eliminar
Content-Type: application/json

{
    "grupo": 1,
    "pais": 1
}
```

---

## Pruebas Principales del Taller

### 1. Listar campeonatos FIFA
```
GET http://localhost:8080/api/campeonatos/listar
```

### 2. Listar grupos de un campeonato
```
GET http://localhost:8080/api/grupos/listarcampeonato/1
```

### 3. Obtener tabla de posiciones
```
GET http://localhost:8080/api/grupos/posiciones/1
```
