# Baozi Store — API REST

Aluno: João Vitor Teske — RU 5258077 — Engenharia de Software

Trabalho da disciplina **Desenvolvimento Web Back-End** (UNINTER).
API REST simples para controle de **clientes**, **produtos** e **pedidos** da Baozi Store, uma pequena loja que vende pão chinês (baozi).

## Tecnologias
- Java 17+
- Spring Boot 3 (Spring Web + Spring Data JPA)
- Banco relacional H2 (gravado em arquivo em `./data`)
- Maven
- Postman (testes)

## Estrutura (MVC)
```
src/main/java/com/baozistore
├── BaoziStoreApplication.java
├── model/        Cliente, Produto, Pedido (entidades JPA)
├── repository/   ClienteRepository, ProdutoRepository, PedidoRepository (JpaRepository)
└── controller/   ClienteController, ProdutoController, PedidoController (@RestController)
```

## Como executar
**Windows (sem instalar nada):** dê dois cliques em `executar.bat`. Na primeira vez ele baixa um JDK 17 portátil e o Maven para a pasta `.tools` e sobe a API.

**Com Maven instalado:**
```bash
mvn spring-boot:run
```
ou abra o projeto no IntelliJ / Eclipse / VS Code e rode `BaoziStoreApplication`.
A API sobe em `http://localhost:8080`.
Console do banco: `http://localhost:8080/h2-console` (JDBC URL `jdbc:h2:file:./data/baozidb`, usuário `sa`, sem senha).

## Entidades
| Entidade | Campos |
|---|---|
| Cliente | id (Long), nome (String), clienteDesde (LocalDate) |
| Produto | id (Long), nome (String), preco (BigDecimal), estoque (Boolean) |
| Pedido | id (Long), clienteId (Long), produtoId (Long), quantidade (Integer) |

## Endpoints
| Método | Rota | Descrição |
|---|---|---|
| POST | /clientes | Cadastra cliente |
| GET | /clientes | Lista clientes |
| GET | /clientes/{id} | Consulta cliente por ID |
| PUT | /clientes/{id} | Atualiza cliente |
| DELETE | /clientes/{id} | Apaga cliente |
| POST | /produtos | Cadastra produto |
| GET | /produtos | Lista produtos |
| GET | /produtos/{id} | Consulta produto por ID |
| PUT | /produtos/{id} | Atualiza produto |
| DELETE | /produtos/{id} | Apaga produto |
| POST | /pedidos | Registra pedido (valida se cliente e produto existem) |
| GET | /pedidos | Lista pedidos |
| GET | /pedidos/{id} | Consulta pedido por ID |
| PUT | /pedidos/{id} | Atualiza pedido |
| DELETE | /pedidos/{id} | Apaga pedido |

## Exemplos de JSON
```json
POST /clientes  { "nome": "JoaoVitorTeske5258077", "clienteDesde": "2026-11-30" }
POST /produtos  { "nome": "Baozi de Porco", "preco": 8.50, "estoque": true }
POST /pedidos   { "clienteId": 1, "produtoId": 1, "quantidade": 6 }
```

A coleção `postman/BaoziStore.postman_collection.json` traz todas as requisições prontas para importar no Postman.
