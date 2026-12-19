# QA Portfolio — Ручное и интеграционное тестирование (Web UI + API + SQL)

Добро пожаловать в мое портфолио инженера по тестированию (QA Engineer). Здесь собраны примеры тестовой документации, баг-репортов, SQL-проверок и API-тестов для двух веб-приложений.

## Структура репозитория

| Проект | Стек и область тестирования | Артефакты в репозитории |
| :--- | :--- | :--- |
| **[Swag Labs](./swag-labs/)** | E-commerce веб-приложение (`saucedemo.com`). Функциональное и исследовательское тестирование UI, локализация ошибок через Chrome DevTools. | • [Чек-лист](./swag-labs/checklist.md)<br>• [10 тест-кейсов](./swag-labs/test-cases.md)<br>• [6 баг-репортов](./swag-labs/bug-reports.md)<br>• [Скриншоты и логи](./swag-labs/screenshots/) |
| **[02. Warehouse WMS & Async Reservation](./warehouse-wms-api-db/)** | Система складского учета и транзакционного резервирования (Python, FastAPI, PostgreSQL, React, Docker). Тестирование UI, REST API (Swagger), целостности БД, фонового воркера (TTL) и конкурентных запросов (`SELECT ... FOR UPDATE`). | • [Чек-лист](./warehouse-wms-api-db/checklist.md)<br>• [8 тест-кейсов](./warehouse-wms-api-db/test-cases.md)<br>• [2 баг-репорта](./warehouse-wms-api-db/bug-reports.md)<br>• [SQL-проверки](./warehouse-wms-api-db/sql-checks.sql) |

## Инструменты и навыки
* **Тест-дизайн и документация:** составление чек-листов, тест-кейсов (классы эквивалентности, анализ граничных значений, переходы состояний, предугадывание ошибок) и баг-репортов по стандартам QA.
* **Тестирование API и Web:** Swagger (OpenAPI), Chrome DevTools (Console, Network, Application/Cookies).
* **Базы данных и инфраструктура:** PostgreSQL, pgAdmin 4, написание SQL-запросов для проверки целостности данных и транзакций, Git, GitHub, Docker / Docker Compose.
