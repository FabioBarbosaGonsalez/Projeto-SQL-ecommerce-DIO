# Projeto Lógico de Banco de Dados: E-commerce 🚀

Projeto desenvolvido para o desafio "Construindo seu Primeiro Projeto Lógico de Banco de Dados" da Digital Innovation One (DIO)

## 1. Descrição do Projeto

O objetivo deste projeto foi criar um esquema de banco de dados completo para um cenário de E-commerce. A partir da modelagem conceitual, foi aplicado o mapeamento para o modelo lógico (DER) e, em seguida, implementado o script SQL para a criação do banco de dados, tabelas e relacionamentos.

O projeto também inclui a persistência de dados (INSERTs) para popular o banco e a criação de queries (SELECTs).

## 2. Refinamentos do Modelo

O modelo inicial foi refinado para atender às seguintes regras de negócio:

* **Cliente PJ e PF:** A tabela "Clients" foi adaptada para aceitar tanto Pessoas Físicas quanto Pessoas Jurídicas, garantindo que um cliente só possa ser de um tipo.
* **Formas de Pagamento:** O modelo permite que um pedido tenha um ou mais pagamentos associados na tabela.
* **Entrega:** A tabela "Orders" foi atualizada para incluir uma coluna "trackingCode" (código de rastreio), que armazena o status da entrega.

## 3. Esquema Lógico (Tabelas Criadas)

![Diagrama E-R do Banco de Dados](diagrama.png)

O banco de dados "ecommerce" é composto pelas seguintes tabelas:

* "Clients": Armazena os dados dos clientes
* "Product": Tabela principal de produtos
* "Supplier": Fornecedores que disponibilizam produtos
* "Seller": Vendedores terceirizados que vendem na plataforma
* "Stock": Locais de estoque
* "Orders": Registros de pedidos feitos pelos clientes
* "Payment": Formas de pagamento associadas aos pedidos
* "ProductStock": Tabela associativa que controla a quantidade de produtos em cada estoque
* "ProductSupplier": Tabela associativa que define quais fornecedores fornecem quais produtos
* "ProductSeller": Tabela associativa que define quais vendedores vendem quais produtos
* "ProductOrder": Tabela associativa que lista os produtos contidos em cada pedido

## 4. Queries SQL (Consultas)

Foram elaboradas algumas queries para extrair informações estratégicas do banco de dados:

---

### Verificando quantos pedidos foram feitos por cada cliente:

```sql
SELECT c.idClient, concat(c.fname, ' ', c.minit, ' ', c.lname) as completeName, COUNT(o.idClient) as quantityOrder
	FROM Clients as c
    INNER JOIN Orders as o ON c.idClient = o.idClient
    GROUP BY c.idClient;
```
---

### Verificando se algum vendedor também é fornecedor:

```sql
SELECT su.idSupplier, se.idSeller, su.supplierName 
	FROM supplier as su
    INNER JOIN seller as se ON su.CNPJ = se.CNPJ
    ORDER BY idSupplier;
```
---

### Criando uma relação de produtos, fornecedores e estoque:

```sql
select p.pname, p.price, ps.quantity, st.location as stockLocation, su.supplierName, su.CNPJ
	FROM Product as p
    INNER JOIN ProductStock as ps ON p.idProduct = ps.idProduct
    INNER JOIN Stock as st ON ps.idStock = st.idStock
    INNER JOIN ProductSupplier as psu ON p.idProduct = psu.idProduct
    INNER JOIN Supplier as su ON psu.idSupplier = su.idSupplier;
```
---

### Relação de nomes dos fornecedores e nomes dos produtos:

```sql
select p.pname as Product_Name, su.supplierName
	FROM Product as p 
    INNER JOIN ProductSupplier as ps ON p.idProduct = ps.idProduct
    INNER JOIN Supplier as su ON ps.idSupplier = su.idSupplier;
```