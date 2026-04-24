USE ecommerce_refinado;

-- 1. Quantos pedidos foram feitos por cada cliente? (JOIN e GROUP BY)
SELECT c.idClient, COUNT(o.idOrder) as Total_Pedidos
FROM Clients c
LEFT JOIN Orders o ON c.idClient = o.idOrderClient
GROUP BY c.idClient;

-- 2. Lista de Clientes PF com seus nomes completos (Filtro WHERE)
SELECT FirstName, LastName, CPF 
FROM Physical_Person 
WHERE idPPersons IS NOT NULL;

-- 3. Valor total de cada pedido incluindo frete (Atributo derivado)
SELECT idOrder, (Freight + (SELECT SUM(p.Price * po.Quantity) 
                            FROM Product_Order po 
                            JOIN Product p ON po.idPOproduct = p.idProduct 
                            WHERE po.idPOorder = o.idOrder)) as Valor_Total_Com_Frete
FROM Orders o;

-- 4. Pedidos com valor total acima de 1000 reais (HAVING)
-- (Simplificado para fins de exemplo didático)
SELECT idPayOrder, SUM(PaymentValue) as Total_Gasto
FROM Payments
GROUP BY idPayOrder
HAVING Total_Gasto > 1000;

-- 5. Recuperar Nome do Cliente, Status do Pedido e Código de Rastreio (Junção Complexa)
SELECT 
    COALESCE(pf.FirstName, pj.SocialName) as Cliente,
    o.OrderStatus,
    o.TrackingCode
FROM Clients c
LEFT JOIN Physical_Person pf ON c.idClient = pf.idPPersons
LEFT JOIN Legal_Person pj ON c.idClient = pj.idLPersons
JOIN Orders o ON c.idClient = o.idOrderClient;