-- Criação do banco de dados
CREATE DATABASE ecommerce_refinado;
USE ecommerce_refinado;

-- Tabela Cliente (Base para PF e PJ)
CREATE TABLE Clients(
    idClient INT AUTO_INCREMENT PRIMARY KEY,
    Address VARCHAR(255),
    ClientType ENUM('PF', 'PJ') NOT NULL
);

-- Especialização: Pessoa Física
CREATE TABLE Physical_Person(
    idPPersons INT PRIMARY KEY,
    CPF CHAR(11) NOT NULL,
    FirstName VARCHAR(45),
    LastName VARCHAR(45),
    CONSTRAINT unique_cpf_pp UNIQUE (CPF),
    CONSTRAINT fk_pp_client FOREIGN KEY (idPPersons) REFERENCES Clients(idClient) ON DELETE CASCADE
);

-- Especialização: Pessoa Jurídica
CREATE TABLE Legal_Person(
    idLPersons INT PRIMARY KEY,
    CNPJ CHAR(14) NOT NULL,
    SocialName VARCHAR(255) NOT NULL,
    CONSTRAINT unique_cnpj_lp UNIQUE (CNPJ),
    CONSTRAINT fk_lp_client FOREIGN KEY (idLPersons) REFERENCES Clients(idClient) ON DELETE CASCADE
);

-- Produto
CREATE TABLE Product(
    idProduct INT AUTO_INCREMENT PRIMARY KEY,
    Pname VARCHAR(255) NOT NULL,
    Category ENUM('Eletrônico','Vestuário','Brinquedos','Alimentos','Móveis') NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);

-- Pedido (Com Entrega integrada)
CREATE TABLE Orders(
    idOrder INT AUTO_INCREMENT PRIMARY KEY,
    idOrderClient INT,
    OrderStatus ENUM('Cancelado','Confirmado','Em processamento') DEFAULT 'Em processamento',
    Description VARCHAR(255),
    Freight FLOAT DEFAULT 10,
    TrackingCode VARCHAR(45),
    CONSTRAINT fk_orders_client FOREIGN KEY (idOrderClient) REFERENCES Clients(idClient)
);

-- Pagamento (Um pedido pode ter várias formas)
CREATE TABLE Payments(
    idPayment INT AUTO_INCREMENT PRIMARY KEY,
    idPayOrder INT,
    TypePayment ENUM('Boleto', 'Cartão', 'Pix'),
    PaymentValue DECIMAL(10,2),
    CONSTRAINT fk_payment_order FOREIGN KEY (idPayOrder) REFERENCES Orders(idOrder)
);

-- Relação Produto/Pedido
CREATE TABLE Product_Order(
    idPOproduct INT,
    idPOorder INT,
    Quantity INT DEFAULT 1,
    PRIMARY KEY (idPOproduct, idPOorder),
    CONSTRAINT fk_productorder_product FOREIGN KEY (idPOproduct) REFERENCES Product(idProduct),
    CONSTRAINT fk_productorder_order FOREIGN KEY (idPOorder) REFERENCES Orders(idOrder)
);