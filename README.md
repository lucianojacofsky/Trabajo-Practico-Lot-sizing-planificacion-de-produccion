# TP2 - Lot sizing: planificación de producción

Trabajo práctico de Aplicaciones Computacionales en Negocios (Universidad Torcuato Di Tella).

Planificación mensual de producción de una fábrica con 5 productos durante 24 meses, modelada con programación lineal entera mixta en ZIMPL y resuelta con SCIP.

## El problema

- 5 productos, 24 meses, demanda conocida por producto y mes.
- Capacidad de 120 unidades por producto y mes, en lotes de 10 unidades.
- Depósito de 900 unidades entre todos los productos, sin stock inicial.
- Costo de producción de $370 por unidad.
- Objetivo: cumplir toda la demanda minimizando el costo de fabricación.

## Modelos

| Archivo | Qué resuelve | Resultado |
|:--|:--|:--|
| `modelo1.zpl` | Modelo base | $2.904.500 |
| `modelo2.zpl` | Límite de 300 unidades por mes en total | Infactible |
| `modelo3.zpl` | Límite de 300 + tercerización de hasta 200 unidades por mes a $540 | $3.128.900 |
| `modelo4.zpl` | Igual que el 3, con un pedido mínimo de 20 unidades al tercerizar | $3.128.900 |
| `modelo5.zpl` | Capacidad mínima del depósito (la capacidad pasa a ser una variable) | 705 unidades |

Con el modelo base (sin límite mensual ni tercerización), la capacidad mínima del depósito es 555 unidades. Es el mismo modelo 5 sin las restricciones de tercerización.

## Variables principales

- `k[p,t]`: lotes de 10 unidades producidos del producto `p` en el mes `t` (entera, entre 0 y 12).
- `s[p,t]`: stock del producto `p` al final del mes `t`.
- `q[p,t]`: unidades tercerizadas (modelos 3, 4 y 5).
- `z[p,t]`: binaria, vale 1 si se terceriza el producto `p` en el mes `t` (modelos 4 y 5).
- `S`: capacidad del depósito (modelo 5).

## Datos

`demanda.dat` tiene una línea por producto y mes, con el formato `producto mes demanda`. Los modelos lo leen con:

```
param d[P*T] := read "demanda.dat" as "<1n,2n> 3n";
```

## Cómo correrlo

Hace falta [SCIP](https://scipopt.org) con ZIMPL incluido. Desde la carpeta donde están los archivos:

```
scip -c "read modelo1.zpl optimize display solution quit"
```

Para guardar el resultado en un archivo:

```
scip -c "read modelo1.zpl optimize display solution quit" > resultado1.txt
```

Repetir cambiando el número de modelo. Los valores del objetivo tienen que coincidir con la tabla de arriba.

## Informe

El detalle de cada modelo (variables, función objetivo, restricciones y resultados) está en `informe.pdf`.
