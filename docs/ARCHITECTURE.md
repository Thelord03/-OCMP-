# Especificación Técnica de Arquitectura

## 1. Flujo de Migración y Liquidación
El sistema utiliza un modelo híbrido de validación para garantizar que cada operación registrada en un sistema tradicional tenga su respaldo criptográfico inmutable sin detener la operación diaria:

1. **Captura de Evento:** El sistema origen genera un comprobante de operación (ej. orden de pago, transferencia de activo o cambio de estado).
2. **Normalización y Hash:** El adaptador local genera un hash criptográfico (`SHA-256` / `Keccak-256`) de los datos sensibles para preservar la privacidad *off-chain*.
3. **Registro y Liquidación Atómica:** El contrato `SettlementCore.sol` recibe el identificador de operación, valida los permisos del operador y ejecuta la transferencia o registro de valor en el mismo bloque.

## 2. Seguridad y Control de Acceso
* **Principio de mínimo privilegio:** Solo direcciones autorizadas (nodos validadores de migración) pueden emitir registros de estado inicial.
* **Prevención de duplicados:** Cada identificador de transacción *legacy* (`legacyTxId`) se indexa on-chain para impedir el doble gasto o migraciones repetidas.
* **Pausabilidad de emergencia:** Mecanismo de circuito cerrado (*Circuit Breaker*) ante anomalías detectadas durante la transición.
