USE ecommerce_refinado;

-- Inserindo Clientes
INSERT INTO Clients (Address, ClientType) VALUES ('Rua Flores 123, SP', 'PF'), ('Av Central 45, RJ', 'PJ');

-- Detalhando os Clientes (ID 1 é PF, ID 2 é PJ)
INSERT INTO Physical_Person (idPPersons, CPF, FirstName, LastName) VALUES (1, '12345678901', 'Ricardo', 'Silva');
INSERT INTO Legal_Person (idLPersons, CNPJ, SocialName) VALUES (2, '12345678000199', 'Tech Solutions LTDA');

-- Inserindo Produtos
INSERT INTO Product (Pname, Category, Price) VALUES 
('Mouse Gamer', 'Eletrônico', 150.00),
('Monitor 4K', 'Eletrônico', 2500.00),
('Cadeira Office', 'Móveis', 800.00);

-- Inserindo Pedidos
INSERT INTO Orders (idOrderClient, OrderStatus, Description, TrackingCode) VALUES 
(1, 'Confirmado', 'Compra de periféricos', 'BR123456789'),
(2, 'Em processamento', 'Equipamento de escritório', 'BR987654321');

-- Inserindo Pagamentos
INSERT INTO Payments (idPayOrder, TypePayment, PaymentValue) VALUES 
(1, 'Pix', 150.00),
(2, 'Boleto', 3300.00);

-- Itens do Pedido
INSERT INTO Product_Order (idPOproduct, idPOorder, Quantity) VALUES (1, 1, 1), (2, 2, 1), (3, 2, 1);