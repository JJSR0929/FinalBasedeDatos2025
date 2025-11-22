# Ejemplos de Peticiones para Postman

## Configuración Base
- URL Base: `http://localhost:8080`
- Content-Type: `application/json`

---

## MONEDAS

### 1. Listar todas las monedas
**GET** `http://localhost:8080/api/monedas/listar`

### 2. Obtener una moneda por ID
**GET** `http://localhost:8080/api/monedas/1`

### 3. Crear una nueva moneda
**POST** `http://localhost:8080/api/monedas/`

Body (JSON):
```json
{
  "moneda": "Dólar Estadounidense",
  "sigla": "USD",
  "simbolo": "$",
  "emisor": "Reserva Federal de Estados Unidos"
}
```

Otro ejemplo:
```json
{
  "moneda": "Euro",
  "sigla": "EUR",
  "simbolo": "€",
  "emisor": "Banco Central Europeo"
}
```

### 4. Actualizar una moneda
**PUT** `http://localhost:8080/api/monedas/`

Body (JSON):
```json
{
  "id": 1,
  "moneda": "Dólar Estadounidense",
  "sigla": "USD",
  "simbolo": "$",
  "emisor": "Reserva Federal de Estados Unidos"
}
```

### 5. Eliminar una moneda
**DELETE** `http://localhost:8080/api/monedas/1`

---

## PAÍSES

### 1. Listar todos los países
**GET** `http://localhost:8080/api/paises/listar`

### 2. Obtener un país por ID
**GET** `http://localhost:8080/api/paises/1`

### 3. Crear un nuevo país
**POST** `http://localhost:8080/api/paises/`

Body (JSON):
```json
{
  "pais": "Estados Unidos",
  "codigoAlfa2": "US",
  "codigoAlfa3": "USA",
  "idMoneda": 1
}
```

Otro ejemplo:
```json
{
  "pais": "Colombia",
  "codigoAlfa2": "CO",
  "codigoAlfa3": "COL",
  "idMoneda": 3
}
```

### 4. Actualizar un país
**PUT** `http://localhost:8080/api/paises/`

Body (JSON):
```json
{
  "id": 1,
  "pais": "Estados Unidos de América",
  "codigoAlfa2": "US",
  "codigoAlfa3": "USA",
  "idMoneda": 1
}
```

### 5. Eliminar un país
**DELETE** `http://localhost:8080/api/paises/1`

---

## CAMBIOS

### 1. Listar todos los cambios
**GET** `http://localhost:8080/api/cambios/listar`

### 2. Listar cambios por moneda y rango de fechas
**GET** `http://localhost:8080/api/cambios/listarPorMoneda?idMoneda=1&fechaInicio=2023-01-01&fechaFin=2023-12-31`

Parámetros:
- `idMoneda`: ID de la moneda (ej: 1)
- `fechaInicio`: Fecha de inicio en formato yyyy-MM-dd (ej: 2023-01-01)
- `fechaFin`: Fecha de fin en formato yyyy-MM-dd (ej: 2023-12-31)

### 3. Obtener un cambio por ID
**GET** `http://localhost:8080/api/cambios/1`

### 4. Crear un nuevo cambio
**POST** `http://localhost:8080/api/cambios/`

Body (JSON):
```json
{
  "idMoneda": 1,
  "fecha": "2023-06-15T10:00:00",
  "cambio": 3850.50
}
```

Otro ejemplo:
```json
{
  "idMoneda": 2,
  "fecha": "2023-07-20T10:00:00",
  "cambio": 4320.00
}
```

### 5. Actualizar un cambio
**PUT** `http://localhost:8080/api/cambios/`

Body (JSON):
```json
{
  "id": 1,
  "idMoneda": 1,
  "fecha": "2023-06-15T10:00:00",
  "cambio": 3860.00
}
```

### 6. Eliminar un cambio
**DELETE** `http://localhost:8080/api/cambios/1`

---

## USUARIOS

### 1. Listar todos los usuarios
**GET** `http://localhost:8080/api/usuarios/listar`

### 2. Obtener un usuario por ID
**GET** `http://localhost:8080/api/usuarios/1`

### 3. Buscar usuario por nombre de usuario
**GET** `http://localhost:8080/api/usuarios/buscar/admin`

### 4. Crear un nuevo usuario
**POST** `http://localhost:8080/api/usuarios/`

Body (JSON):
```json
{
  "usuario": "admin",
  "nombre": "Administrador",
  "clave": "admin123",
  "activo": true
}
```

Otro ejemplo:
```json
{
  "usuario": "usuario1",
  "nombre": "Usuario Prueba",
  "clave": "pass123",
  "activo": true
}
```

### 5. Actualizar un usuario
**PUT** `http://localhost:8080/api/usuarios/`

Body (JSON):
```json
{
  "id": 1,
  "usuario": "admin",
  "nombre": "Administrador del Sistema",
  "clave": "newpass123",
  "activo": true
}
```

### 6. Eliminar un usuario
**DELETE** `http://localhost:8080/api/usuarios/1`

---

## Flujo de Prueba Sugerido

1. **Ejecutar scripts SQL**
   - Ejecutar DDL Monedas.sql en SQL Server
   - (Opcional) Ejecutar DML Monedas.sql para datos de prueba

2. **Listar monedas** (GET /api/monedas/listar)
   - Verificar que se cargaron las monedas del script DML

3. **Listar países** (GET /api/paises/listar)
   - Verificar que se cargaron los países del script DML

4. **Crear un usuario** (POST /api/usuarios/)
   - Crear usuario admin
   - Crear usuario de prueba

5. **Buscar usuario** (GET /api/usuarios/buscar/admin)
   - Verificar que encuentra el usuario

6. **Crear cambios** (POST /api/cambios/)
   - Crear varios cambios para USD con diferentes fechas
   - Crear cambios para EUR

7. **Listar cambios** (GET /api/cambios/listar)
   - Verificar que se crearon correctamente

8. **Consultar cambios por rango de fechas** (GET /api/cambios/listarPorMoneda) ⭐
   - Probar con diferentes rangos de fechas
   - Verificar que solo retorna los cambios dentro del rango

9. **Actualizar registros** (PUT)
   - Actualizar una moneda
   - Actualizar un país
   - Actualizar un cambio
   - Actualizar un usuario

10. **Eliminar registros** (DELETE)
    - Eliminar un cambio
    - Eliminar un usuario
    - (Opcional) Eliminar un país
    - (Opcional) Eliminar una moneda

---

## Notas Importantes

- Las fechas en CambioMoneda deben estar en formato `yyyy-MM-ddTHH:mm:ss` (ej: 2023-06-15T10:00:00)
- Las fechas en consultas deben estar en formato `yyyy-MM-dd` (ej: 2023-06-15)
- La tabla CambioMoneda tiene un Id autoincremental (no clave compuesta)
- Los campos Imagen, Mapa, Bandera y Foto son VARBINARY(MAX) (pueden ser null)
- Al crear un país, solo necesitas enviar el idMoneda, no el objeto completo
- Se recomienda ejecutar primero los scripts DDL y DML incluidos en el proyecto
- El campo Activo en Usuario es BIT (true/false)
