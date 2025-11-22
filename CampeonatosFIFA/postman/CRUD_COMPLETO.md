# API REST - CRUD Completo

Base URL: `http://localhost:8080/api`

---

## 1. PAÍSES (/api/paises)

### Listar todos los países
```
GET http://localhost:8080/api/paises/listar
```

### Obtener país por ID
```
GET http://localhost:8080/api/paises/obtener/1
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

## 2. CAMPEONATOS (/api/campeonatos)

### Listar todos los campeonatos
```
GET http://localhost:8080/api/campeonatos/listar
```

### Obtener campeonato por ID
```
GET http://localhost:8080/api/campeonatos/obtener/1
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

### Eliminar campeonato
```
DELETE http://localhost:8080/api/campeonatos/eliminar/1
```

---

## 3. GRUPOS (/api/grupos)

### Listar todos los grupos
```
GET http://localhost:8080/api/grupos/listar
```

### Obtener grupo por ID
```
GET http://localhost:8080/api/grupos/obtener/1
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

### Eliminar grupo
```
DELETE http://localhost:8080/api/grupos/eliminar/1
```

### **Métodos Especiales:**

#### Listar grupos de un campeonato
```
GET http://localhost:8080/api/grupos/listarcampeonato/1
```

#### Obtener tabla de posiciones de un grupo
```
GET http://localhost:8080/api/grupos/posiciones/1
```

---

## 4. GRUPO-PAÍS (/api/grupopais)

### Listar todas las asignaciones
```
GET http://localhost:8080/api/grupopais/listar
```

### Obtener asignación específica
```
POST http://localhost:8080/api/grupopais/obtener
Content-Type: application/json

{
    "grupo": 1,
    "pais": 1
}
```

### Crear asignación (asignar país a grupo)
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

## Resumen de Endpoints

| Entidad | Listar | Obtener | Crear | Actualizar | Eliminar | Especiales |
|---------|--------|---------|-------|------------|----------|------------|
| **Pais** | GET /listar | GET /obtener/{id} | POST /crear | PUT /actualizar/{id} | DELETE /eliminar/{id} | - |
| **Campeonato** | GET /listar | GET /obtener/{id} | POST /crear | PUT /actualizar/{id} | DELETE /eliminar/{id} | - |
| **Grupo** | GET /listar | GET /obtener/{id} | POST /crear | PUT /actualizar/{id} | DELETE /eliminar/{id} | GET /listarcampeonato/{id}<br>GET /posiciones/{id} |
| **GrupoPais** | GET /listar | POST /obtener | POST /crear | - | DELETE /eliminar | - |

---

## Notas Importantes

1. **Todos los controladores tienen CRUD completo** (Create, Read, Update, Delete)
2. **Las queries están en los repositorios**, no en los controladores
3. **Se respeta la arquitectura limpia**: Controller → Repository → Database
4. **Métodos especiales** solo cuando se necesitan (ej: listar grupos por campeonato)
5. **GrupoPais** no tiene actualizar porque es una relación simple (solo crear/eliminar)

---

## Códigos de Respuesta HTTP

- `200 OK` - Operación exitosa
- `201 Created` - Recurso creado exitosamente
- `404 Not Found` - Recurso no encontrado
- `400 Bad Request` - Datos inválidos
- `500 Internal Server Error` - Error del servidor
