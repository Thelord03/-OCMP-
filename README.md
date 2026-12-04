# Open Crypto Migration Protocol (OCMP)

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Status: Alpha / Testnet](https://img.shields.io/badge/Status-Alpha-blue.svg)]()

Infraestructura modular de código abierto diseñada para migrar sistemas empresariales tradicionales (*legacy*) hacia una arquitectura nativa en blockchain, con liquidación instantánea, interoperabilidad *cross-chain* y costos de transacción cercanos a cero.

## 🚀 El Problema que Resolvemos
Las organizaciones tradicionales enfrentan altos costos operativos, latencia en liquidaciones y silos de liquidez. Al mismo tiempo, las soluciones cripto actuales presentan fricciones técnicas (gestión de llaves privadas, volatilidad de tarifas de gas y complejidad de integración) que impiden su adopción masiva.

**OCMP** actúa como puente operativo: permite tokenizar flujos de valor y automatizar acuerdos comerciales mediante contratos inteligentes auditables, manteniendo una experiencia de usuario transparente.

## 🏗️ Arquitectura del Sistema
El protocolo se divide en tres capas desacopladas:
1. **Capa de Adaptadores Legacy (`/src/adapters`):** Conectores REST/GraphQL que traducen eventos de bases de datos tradicionales en transacciones verificables.
2. **Núcleo de Liquidación On-Chain (`/contracts`):** Contratos inteligentes encargados de la emisión de recibos tokenizados, validación de estados y liquidación atómica.
3. **Capa de Abstracción de Usuario:** Gestión automatizada de tarifas y firmas para evitar fricciones al usuario final.

Para más detalles técnicos, consulta [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## 📂 Estructura del Repositorio
* `/contracts`: Contratos inteligentes base en Solidity.
* `/docs`: Especificaciones técnicas, diagramas de flujo y modelo económico.
* `/src`: SDK de integración y scripts de migración (en desarrollo activo).

## 🗺️ Hoja de Ruta (Roadmap)
- [x] **Fase 1:** Definición de arquitectura y contratos base de liquidación.
- [ ] **Fase 2:** Despliegue en Testnet pública y pruebas de estrés de alto volumen.
- [ ] **Fase 3:** SDK en TypeScript/Python para migración automatizada de bases de datos.
- [ ] **Fase 4:** Auditoría de seguridad externa y lanzamiento en Mainnet.

## 🤝 Contribuciones
Este es un proyecto de código abierto. Las contribuciones, reportes de errores (*Issues*) y propuestas de mejora (*Pull Requests*) son bienvenidos.

## 📄 Licencia
Distribuido bajo la licencia **MIT**. Consulta el archivo `LICENSE` para más información.