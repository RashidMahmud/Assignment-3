## 📌 Project Overview & Objectives

This repository contains the architecture, Entity-Relationship Diagram (ERD) mapping, rigorous schema definitions, and production-ready intermediate-to-advanced SQL queries built for a high-traffic football ticketing architecture.

### Core Architectural Features:

- **Comprehensive Entity Framework:** Fully resolved 1-to-Many (`Users` to `Bookings`) and Many-to-1 (`Bookings` to `Matches`) database structural relationships.
- **Robust Domain Integrity:** Strong schema checking with nested `CHECK` constraints controlling user roles, system ticket lifecycles, and transactional financial states.
- **Advanced Query Engine:** Implementation of advanced pattern matching, dynamic state-handling via null coalescing wrappers, relational query optimization using analytical inner/outer joins, nested aggregations, and cursor pagination.
