# Base de Datos: logistica_mantenimiento

## Objetivo

Base de datos orientada a la gestión logística y mantenimiento de camiones, semirremolques, colaboradores, talleres, repuestos y control de gastos operativos.

---

# Tablas principales

## 1. camiones

Información general de unidades tractoras.

| Campo | Tipo | Descripción |
|---|---|---|
| id_camion | INT | Identificador único del camión |
| patente | VARCHAR(20) | Patente de la unidad |
| marca | VARCHAR(50) | Marca del camión |
| modelo | VARCHAR(50) | Modelo |
| anio | INT | Año |
| id_interno | VARCHAR(20) | Código interno |
| numero_chasis | VARCHAR(100) | Número de chasis |
| numero_motor | VARCHAR(100) | Número de motor |
| vencimiento_habilitacion | DATE | Vencimiento de habilitación |
| sucursal | VARCHAR(100) | Sucursal asignada |
| compania_seguros | VARCHAR(100) | Compañía aseguradora |
| poliza | VARCHAR(50) | Número de póliza |

---

## 2. semis

Información de semirremolques.

| Campo | Tipo | Descripción |
|---|---|---|
| id_semi | INT | Identificador único |
| marca | VARCHAR(50) | Marca |
| modelo | VARCHAR(100) | Modelo |
| anio | INT | Año |
| patente | VARCHAR(20) | Patente |
| id_interno | VARCHAR(20) | Código interno |
| numero_chasis | VARCHAR(100) | Número de chasis |
| sucursal | VARCHAR(100) | Sucursal |
| compania_seguros | VARCHAR(100) | Seguro |
| poliza | VARCHAR(50) | Número de póliza |
| vencimiento | DATE | Fecha de vencimiento |

---

## 3. colaboradores

Información de choferes y colaboradores.

| Campo | Tipo | Descripción |
|---|---|---|
| id_colaborador | INT | Identificador único |
| nombre_completo | VARCHAR(100) | Nombre y apellido |
| direccion | VARCHAR(200) | Dirección |
| id_fiscal | VARCHAR(30) | DNI/CUIT |
| sucursal | VARCHAR(100) | Sucursal |
| clase | VARCHAR(50) | Clase de licencia/categoría |
| tipo | VARCHAR(50) | Tipo de colaborador |

---

## 4. tipos_taller

Categorías de talleres.

| Campo | Tipo | Descripción |
|---|---|---|
| id_tipo_taller | INT | Identificador |
| nombre_tipo | VARCHAR(50) | Mecánico, electricista, gomería, etc. |

---

## 5. talleres

Información de talleres y proveedores de servicios.

| Campo | Tipo | Descripción |
|---|---|---|
| id_taller | INT | Identificador |
| nombre | VARCHAR(100) | Nombre del taller |
| id_tipo_taller | INT | Relación con tipos_taller |
| direccion | VARCHAR(200) | Dirección |
| telefono | VARCHAR(50) | Teléfono |
| observaciones | TEXT | Comentarios |

---

## 6. casas_repuestos

Proveedores de repuestos.

| Campo | Tipo | Descripción |
|---|---|---|
| id_casa_repuesto | INT | Identificador |
| nombre | VARCHAR(100) | Nombre comercial |
| direccion | VARCHAR(200) | Dirección |
| telefono | VARCHAR(50) | Teléfono |
| observaciones | TEXT | Comentarios |

---

## 7. repuestos

Catálogo de repuestos.

| Campo | Tipo | Descripción |
|---|---|---|
| id_repuesto | INT | Identificador |
| nombre_repuesto | VARCHAR(100) | Nombre del repuesto |
| categoria | VARCHAR(100) | Categoría |
| marca | VARCHAR(100) | Marca |
| descripcion | TEXT | Detalles |

---

## 8. mantenimientos

Eventos de mantenimiento realizados sobre camiones.

| Campo | Tipo | Descripción |
|---|---|---|
| id_mantenimiento | INT | Identificador |
| id_camion | INT | Relación con camiones |
| id_taller | INT | Relación con talleres |
| fecha | DATE | Fecha del mantenimiento |
| tipo_mantenimiento | VARCHAR(100) | Preventivo/correctivo |
| descripcion | TEXT | Trabajo realizado |
| km_actual | INT | Kilometraje |
| costo_mano_obra | DECIMAL(12,2) | Costo de mano de obra |
| costo_total | DECIMAL(12,2) | Costo total |
| observaciones | TEXT | Comentarios |

---

## 9. mantenimiento_repuestos

Repuestos utilizados en cada mantenimiento.

| Campo | Tipo | Descripción |
|---|---|---|
| id_mantenimiento_repuesto | INT | Identificador |
| id_mantenimiento | INT | Relación con mantenimientos |
| id_repuesto | INT | Relación con repuestos |
| id_casa_repuesto | INT | Relación con proveedor |
| cantidad | INT | Cantidad utilizada |
| precio_unitario | DECIMAL(12,2) | Precio unitario |
| precio_total | DECIMAL(12,2) | Precio total |

---

## 10. cheques

Registro de cheques emitidos o recibidos.

| Campo | Tipo | Descripción |
|---|---|---|
| id_cheque | INT | Identificador |
| numero_cheque | VARCHAR(50) | Número de cheque |
| banco | VARCHAR(100) | Banco |
| titular | VARCHAR(100) | Titular |
| monto | DECIMAL(12,2) | Monto |
| fecha_emision | DATE | Fecha emisión |
| fecha_vencimiento | DATE | Fecha vencimiento |
| destinatario | VARCHAR(100) | Destinatario |
| concepto | VARCHAR(200) | Concepto |
| observaciones | TEXT | Comentarios |

---

## 11. camion_colaborador

Asignación de colaboradores a camiones.

| Campo | Tipo | Descripción |
|---|---|---|
| id_asignacion | INT | Identificador |
| id_camion | INT | Relación con camiones |
| id_colaborador | INT | Relación con colaboradores |
| fecha_inicio | DATE | Inicio de asignación |
| fecha_fin | DATE | Fin de asignación |
| rol | VARCHAR(50) | Rol |
| observaciones | TEXT | Comentarios |

---

## 12. pagos

Registro de pagos realizados mediante cheques asociados a mantenimientos o compra de repuestos.

| Campo | Tipo | Descripción |
|---|---|---|
| id_pago | INT | Identificador único del pago |
| id_cheque | INT | Relación con tabla cheques |
| id_mantenimiento | INT | Relación con mantenimientos |
| id_mantenimiento_repuesto | INT | Relación con mantenimiento_repuestos |
| fecha_pago | DATE | Fecha del pago |
| monto_pagado | DECIMAL(12,2) | Monto pagado |
| concepto | VARCHAR(200) | Concepto o detalle |
| observaciones | TEXT | Comentarios adicionales |
---

# Relaciones principales

- mantenimientos → camiones
- mantenimientos → talleres
- talleres → tipos_taller
- mantenimiento_repuestos → mantenimientos
- mantenimiento_repuestos → repuestos
- mantenimiento_repuestos → casas_repuestos
- camion_colaborador → camiones
- camion_colaborador → colaboradores
- pagos → cheques
- pagos → mantenimientos
- pagos → mantenimiento_repuestos
- pagos → calendario
---

# Diagrama Entidad-Relación

![DER](der.png)

# Posibles análisis futuros

- Costos de mantenimiento por camión
- Historial de reparaciones
- Talleres más utilizados
- Gastos por proveedor
- Consumo de repuestos
- Seguimiento de vencimientos
- Asignación histórica de choferes
- KPIs operativos y mantenimiento