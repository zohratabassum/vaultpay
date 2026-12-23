# VaultPay — Java Digital Wallet Simulation

VaultPay is an academic, no-real-money wallet simulation for VTU 1BCS302. The verified migration keeps the existing React/Vite interface and replaces the Python backend with Java 17, Spring Boot, Maven, MongoDB, BigDecimal processing, and the requested OOP model.

## Run

```bash
cd java-backend
mvn test
mvn spring-boot:run
```

The backend exposes the existing `/api/vaultpay/*` contract on port 8080 by default. Configure `PORT`, `MONGO_URL`, `DB_NAME`, and `CORS_ORIGINS`. The frontend is in `frontend/` and calls the backend through relative `/api` paths.

## Verification

- Maven/JUnit regression suite passes
- Public API smoke, validation, duplicate protection, persistence, reset, CSV, and concurrent transfer checks pass
- Desktop browser add-money, send-money, receipts, history, and CSV flow passes with zero console/network errors
- No real money, payment credentials, bank credentials, or mandatory sign-in are used

See `docs/ARCHITECTURE.md` and `memory/SPEC.md` for the OOP/data model and product contract.
