create database ecommerce;
use ecommerce;

CREATE TABLE Clients(
	idClient INT auto_increment NOT NULL,
    fname VARCHAR(15) NOT NULL,
    minit VARCHAR(3),
    lname VARCHAR(15) NOT NULL,
    CPF CHAR(11)  NOT NULL,
    address VARCHAR(45), 
    bdate DATE NOT NULL,
    
    constraint pk_idClient primary key (idClient),
    constraint unique_cpf_client UNIQUE(CPF)
);
    
CREATE TABLE Product(
	idProduct INT auto_increment NOT NULL,
    pname VARCHAR(60) NOT NULL,
    category ENUM('Eletrônico', 'Vestuário', 'Brinquedos', 'Alimentos'),
    price DECIMAL(10,2) NOT NULL,
    assessment FLOAT,
    
    constraint pk_idProduct primary key (idProduct),
    constraint ck_product_price CHECK (price>0),
    constraint ck_product_assessment CHECK (assessment>0 and assessment<=10)
);
    
CREATE TABLE Supplier(
	idSupplier INT auto_increment NOT NULL,
    supplierName VARCHAR(45) NOT NULL,
    CNPJ CHAR(14) NOT NULL,
    companyName VARCHAR(45),
    contact VARCHAR(11) NOT NULL,
    
    constraint pk_idSupplier primary key (idSupplier),
    constraint unique_cnpj_supplier UNIQUE(CNPJ)
);

CREATE TABLE Seller(
	idSeller INT auto_increment NOT NULL,
    corporateName VARCHAR(45) NOT NULL,
    location VARCHAR(45),
    tradingName VARCHAR(45),
    address VARCHAR(45) NOT NULL,
    CNPJ CHAR(14),
    CPF CHAR(11),
    
    constraint pk_idSeller primary key (idSeller),
    constraint unique_corporateName_seller UNIQUE(corporateName),
    constraint unique_CNPJ_seller UNIQUE(CNPJ),
    constraint unique_CPF_seller UNIQUE(CPF)
);

CREATE TABLE Stock(
	idStock INT auto_increment NOT NULL,
    location VARCHAR(45),
    
    constraint pk_idStock primary key (idStock)
);

CREATE TABLE Orders(
	idOrder INT auto_increment NOT NULL,
    idClient INT NOT NULL,
    orderStatus ENUM('Em andamento', 'Processando', 'Enviado', 'Entregue') NOT NULL DEFAULT 'Processando',
    orderDescription VARCHAR(45),
    shippingFee DECIMAL(10,2),
    
    constraint pk_idOrder primary key (idOrder),
    constraint fk_order_client foreign key (idClient) references Clients(idClient)
);

CREATE TABLE ProductOrder(
	idProduct INT NOT NULL,
    idOrder INT NOT NULL,
    quantity INT NOT NULL,
    productOrderStatus ENUM('Disponível', 'Esgotado') NOT NULL DEFAULT 'Disponível',
    
    primary key (idProduct, idOrder),
	constraint fk_productOrder_idProduct foreign key (idProduct) references Product(idProduct),
	constraint fk_productOrder_idOrder foreign key (idOrder) references Orders(idOrder),
	constraint ck_productOrder_quantity CHECK (quantity > 0)
);
    
 CREATE TABLE ProductStock(
    idProduct INT NOT NULL,
    idStock INT NOT NULL,
    quantity INT NOT NULL,
    status ENUM('Disponível', 'Esgotado') NOT NULL DEFAULT 'Disponível',
    
    primary key (idProduct, idStock),
    constraint fk_productStock_product foreign key (idProduct) references Product(idProduct),
    constraint fk_productStock_stock foreign key (idStock) references Stock(idStock),
	constraint ck_productStock_quantify CHECK (quantity >= 0)
);   

CREATE TABLE ProductSupplier(
    idSupplier INT NOT NULL,
    idProduct INT NOT NULL,
    
    primary key (idSupplier, idProduct),
    constraint fk_ProductSupplier_supplier foreign key (idSupplier) references Supplier(idSupplier),
    constraint fk_ProductSupplier_product foreign key (idProduct) references Product(idProduct)
); 

CREATE TABLE ProductSeller(
    idSeller INT NOT NULL,
    idProduct INT NOT NULL,
    quantity INT NOT NULL,
    
    primary key (idSeller, idProduct),
    constraint fk_productSeller_seller foreign key (idSeller) references Seller(idSeller),
    constraint fk_productSeller_product foreign key (idProduct) references Product(idProduct),
	constraint ck_productSeller_quantify CHECK (quantity >= 0)
);  

CREATE TABLE Payment(
    idPayment INT auto_increment NOT NULL,
    idOrder INT NOT NULL,
    typePayment ENUM('Boleto', 'Cartão'),
    paymentStatus ENUM('Pendente', 'Aprovado', 'Recusado') NOT NULL DEFAULT 'Pendente',
    
    
	constraint pk_idPayment primary key (idPayment),
	constraint fk_payment_idOrder foreign key (idOrder) references Orders(idOrder)
);
    

ALTER TABLE Clients
	ADD COLUMN clientType ENUM('PF','PJ') NOT NULL,
	ADD COLUMN CNPJ CHAR(14),
	MODIFY COLUMN CPF CHAR(11) NULL,
	ADD constraint unique_cnpj_client UNIQUE(CNPJ),
	ADD constraint ck_clientType_clients 
		CHECK (
        (clientType = 'PF' AND CPF IS NOT NULL AND CNPJ IS NULL) OR
		(clientType = 'PJ' AND CNPJ IS NOT NULL AND CPF IS NULL)
        );
        
        
ALTER TABLE Orders
	ADD trackingCode VARCHAR(30);


INSERT INTO Clients (fname, minit, lname, clientType, CPF, CNPJ, address, bdate) VALUES
('Maria', 'S', 'Silva', 'PF', '12345678901', NULL, 'Rua 1, 123, São Paulo', '1990-05-15'),
('Tech Solutions', 'A', 'Ltda', 'PJ', NULL, '11222333000144', 'Av. Faria Lima, 1000, São Paulo', '2015-01-30'),
('João', 'P', 'Santos', 'PF', '98765432100', NULL, 'Rua 2, 456, Rio de Janeiro', '1985-11-20');

INSERT INTO Product (pname, category, price, assessment) VALUES
('Camisa Oficial São Paulo FC', 'Vestuário', 349.90, 10.0),
('Notebook Ultra', 'Eletrônico', 4500.00, 8.5),
('Camiseta Básica', 'Vestuário', 79.90, 8.0),
('Batata Pacote 5kg', 'Alimentos', 29.99, 7.5),
('Fone de Ouvido Bluetooth', 'Eletrônico', 350.00, 9.0);

INSERT INTO Supplier (supplierName, CNPJ, companyName, contact) VALUES
('São Paulo Futebol Clube', '60517984000104', 'São Paulo Futebol Clube', '1137498000'),
('Eletronicos S.A.', '55666777000188', 'Eletronicos do Brasil S.A.', '11987654321'),
('Roupas e Cia', '44555666000177', 'Vestuário Confecções Ltda', '21987654321'),
('Fazenda Feliz', '33444555000166', 'Alimentos Naturais Ltda', '51987654321');

INSERT INTO Seller (corporateName, location, tradingName, address, CNPJ, CPF) VALUES
('São Paulo Futebol Clube', 'São Paulo', 'SAO Store', 'Praça Roberto Gomes Pedrosa, 1', '60517984000104', NULL),
('Eletronicos S.A.', 'São Paulo', 'Loja de Eletronicos', 'Rua Alfa, 100', '55666777000188', NULL),
('Vendedor Ricardo', 'Belo Horizonte', 'Ricardos Imports', 'Av. Beta, 200', NULL, '11122233344');

INSERT INTO Stock (location) VALUES 
('Galpão SP'), 
('Galpão RJ');

INSERT INTO Orders (idClient, orderStatus, orderDescription, shippingFee, trackingCode) VALUES
(1, 'Processando', 'Pedido de Camisa SPFC', 10.00, NULL),
(1, 'Entregue', 'Pedido de Notebook', 15.50, 'BR123456789PY'),
(3, 'Em andamento', 'Pedido de João', 12.00, NULL),
(3, 'Enviado', 'Segundo pedido de João', 10.00, 'BR987654321XY');

INSERT INTO ProductStock (idProduct, idStock, quantity, status) VALUES
(1, 1, 400, 'Disponível'), 
(2, 1, 50, 'Disponível'),  
(3, 2, 200, 'Disponível'), 
(5, 1, 150, 'Disponível'), 
(4, 2, 0, 'Esgotado');     

INSERT INTO ProductSupplier (idSupplier, idProduct) VALUES
(1, 1), 
(2, 2), 
(3, 3), 
(2, 5), 
(4, 4); 

INSERT INTO ProductSeller (idSeller, idProduct, quantity) VALUES
(1, 1, 50), 
(2, 2, 10), 
(3, 5, 30); 

INSERT INTO ProductOrder (idProduct, idOrder, quantity, productOrderStatus) VALUES
(1, 1, 1, 'Disponível'),  
(2, 2, 1, 'Disponível'), 
(3, 3, 2, 'Disponível'),
(5, 3, 1, 'Disponível'), 
(4, 4, 5, 'Disponível'); 

INSERT INTO Payment (idOrder, typePayment, paymentStatus) VALUES
(1, 'Boleto', 'Aprovado'),     
(2, 'Cartão', 'Pendente'),   
(3, 'Boleto', 'Aprovado'),     
(4, 'Cartão', 'Aprovado');



desc clients;
desc orders;

SELECT c.idClient, concat(c.fname, ' ', c.minit, ' ', c.lname) as completeName, COUNT(o.idClient) as quantityOrder
	FROM Clients as c
    INNER JOIN Orders as o ON c.idClient = o.idClient
    GROUP BY c.idClient;

desc seller;
desc supplier;
    
SELECT su.idSupplier, se.idSeller, su.supplierName 
	FROM supplier as su
    INNER JOIN seller as se ON su.CNPJ = se.CNPJ
    ORDER BY idSupplier;
    
desc productstock;
desc product;
desc stock;
desc supplier;
desc productSupplier;

select p.pname, p.price, ps.quantity, st.location as stockLocation, su.supplierName, su.CNPJ
	FROM Product as p
    INNER JOIN ProductStock as ps ON p.idProduct = ps.idProduct
    INNER JOIN Stock as st ON ps.idStock = st.idStock
    INNER JOIN ProductSupplier as psu ON p.idProduct = psu.idProduct
    INNER JOIN Supplier as su ON psu.idSupplier = su.idSupplier;
    
    
desc product;
desc supplier;
desc productSupplier;

select p.pname as Product_Name, su.supplierName
	FROM Product as p 
    INNER JOIN ProductSupplier as ps ON p.idProduct = ps.idProduct
    INNER JOIN Supplier as su ON ps.idSupplier = su.idSupplier;