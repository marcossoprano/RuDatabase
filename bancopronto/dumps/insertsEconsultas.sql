-- ===================================================================================
-- BLOCO DE MANIPULAÇÃO DE DADOS (DML) - INSERÇÃO DE DADOS INICIAIS DE EXEMPLO
-- Popula as tabelas com dados de exemplo para permitir testes e demonstrações.
-- ===================================================================================

INSERT INTO Setor (id_setor, nome, descricao) VALUES
(1, 'Cozinha', 'Preparo das refeições'),
(2, 'Hortifruti', 'Fornecimento de vegetais e frutas'),
(3, 'Limpeza', 'Higienização do ambiente');

INSERT INTO Cargo (id_cargo, nome, salario_base, beneficios) VALUES
(1, 'Cozinheiro', 2500.00, 'Vale alimentação'),
(2, 'Nutricionista', 3500.00, 'Plano de saúde'),
(3, 'Auxiliar de Limpeza', 1800.00, 'Vale transporte');

INSERT INTO Funcionario (id_funcionario, nome, cpf, data_admissao, id_cargo, id_setor) VALUES
(101, 'Maria Souza', '111.222.333-44', '2020-03-15', 1, 1),
(102, 'José Santos', '222.333.444-55', '2021-05-20', 3, 3),
(103, 'Ana Lima', '333.444.555-66', '2019-11-10', 2, 1);

INSERT INTO Turno (id_turno, horario_inicio, horario_fim, id_funcionario) VALUES
(1, '07:00:00', '15:00:00', 101),
(2, '15:00:00', '23:00:00', 102),
(3, '08:00:00', '17:00:00', 103);

INSERT INTO Estudante (matricula, nome, curso, situacao_academica, cpf, data_nascimento) VALUES
('2023001234', 'João Silva', 'Ciência da Computação', 'Regular', '123.456.789-00', '2000-05-15'),
('2023005678', 'Ana Oliveira', 'Engenharia Civil', 'Regular', '987.654.321-00', '1999-08-22');

INSERT INTO Refeicao (id_refeicao, data, tipo, valor, id_estudante) VALUES
(1001, '2023-11-20', 'almoço', 3.50, '2023001234'),
(1002, '2023-11-20', 'jantar', 3.00, '2023005678'),
(1003, '2023-11-21', 'almoço', 3.50, '2023001234');

INSERT INTO Cardapio (id_cardapio, descricao, data_validade, id_refeicao) VALUES
(1, 'Arroz, feijão, frango grelhado, salada', '2023-11-20', 1001),
(2, 'Arroz, feijão, peixe assado, legumes', '2023-11-20', 1002),
(3, 'Arroz integral, lentilha, bife, vegetais', '2023-11-21', 1003);

INSERT INTO Fornecedor (id_fornecedor, nome, cnpj, telefone, id_setor) VALUES
(1, 'Hortifruti Natural', '12.345.678/0001-90', '(82) 9999-8888', 2),
(2, 'Carnes Premium', '98.765.432/0001-10', '(82) 7777-6666', 1);

INSERT INTO Ingrediente (id_ingrediente, nome, quantidade_estoque, data_validade, id_fornecedor) VALUES
(1, 'Arroz', 50.0, '2024-05-30', 1),
(2, 'Feijão', 30.0, '2024-06-15', 1),
(3, 'Peito de frango', 25.0, '2023-11-25', 2),
(4, 'Alface', 10.0, '2023-11-22', 1);


-- ===================================================================================
-- CONSULTAS DE DEMONSTRAÇÃO - JUNÇÕES (JOINS)
-- Exemplos de consultas que combinam dados de múltiplas tabelas.
-- ===================================================================================

-- 1. Listar todas as refeições com nome do estudante (INNER JOIN)
SELECT r.id_refeicao, r.data, r.tipo, r.valor, e.nome AS nome_estudante
FROM Refeicao r
INNER JOIN Estudante e ON r.id_estudante = e.matricula;

-- 2. Funcionários com seus cargos e setores (INNER JOIN)
SELECT f.nome AS nome_funcionario, c.nome AS cargo, s.nome AS setor
FROM Funcionario f
INNER JOIN Cargo c ON f.id_cargo = c.id_cargo
INNER JOIN Setor s ON f.id_setor = s.id_setor;

-- 3. Cardápios para refeições do tipo "almoço" (INNER JOIN)
SELECT c.id_cardapio, c.descricao AS descricao_cardapio, c.data_validade, r.data AS data_refeicao, r.tipo AS tipo_refeicao
FROM Cardapio c
INNER JOIN Refeicao r ON c.id_refeicao = r.id_refeicao
WHERE r.tipo = 'almoço';

-- 4. Fornecedores e seus ingredientes (LEFT JOIN para incluir fornecedores mesmo que não tenham ingredientes cadastrados)
SELECT f.nome AS nome_fornecedor, f.cnpj, i.nome AS nome_ingrediente, i.quantidade_estoque
FROM Fornecedor f
LEFT JOIN Ingrediente i ON f.id_fornecedor = i.id_fornecedor;

-- 5. Turnos dos funcionários do setor "Cozinha" (INNER JOIN)
SELECT t.id_turno, t.horario_inicio, t.horario_fim, f.nome AS nome_funcionario, s.nome AS nome_setor
FROM Turno t
INNER JOIN Funcionario f ON t.id_funcionario = f.id_funcionario
INNER JOIN Setor s ON f.id_setor = s.id_setor
WHERE s.nome = 'Cozinha';

-- 6. Lista de ingredientes com nome do fornecedor e o setor do fornecedor (INNER JOIN)
SELECT i.nome AS ingrediente, i.quantidade_estoque, i.data_validade AS validade_ingrediente,
       f.nome AS fornecedor, s.nome AS setor_fornecedor
FROM Ingrediente i
INNER JOIN Fornecedor f ON i.id_fornecedor = f.id_fornecedor
INNER JOIN Setor s ON f.id_setor = s.id_setor;

-- 7. Estudantes e suas refeições (LEFT JOIN para mostrar estudantes mesmo que não tenham consumido refeições)
SELECT e.nome AS nome_estudante, e.curso, r.id_refeicao, r.tipo AS tipo_refeicao, r.data AS data_refeicao, r.valor AS valor_refeicao
FROM Estudante e
LEFT JOIN Refeicao r ON e.matricula = r.id_estudante;

-- 8. Funcionários que trabalham no setor de limpeza (INNER JOIN com filtro direto)
SELECT f.nome AS nome_funcionario, f.cpf, c.nome AS cargo
FROM Funcionario f
INNER JOIN Setor s ON f.id_setor = s.id_setor
INNER JOIN Cargo c ON f.id_cargo = c.id_cargo
WHERE s.nome = 'Limpeza';

-- 9. Cardápios e as refeições associadas, incluindo refeições que possam não ter cardápio (RIGHT JOIN)
-- (Útil para encontrar refeições órfãs de cardápio, se a lógica permitisse tal estado)
SELECT r.id_refeicao, r.data, r.tipo, c.id_cardapio, c.descricao AS descricao_cardapio
FROM Cardapio c
RIGHT JOIN Refeicao r ON c.id_refeicao = r.id_refeicao;

-- 10. Ingredientes e seus fornecedores, incluindo fornecedores que não forneceram os ingredientes listados (RIGHT JOIN)
-- (Útil para garantir que todos os fornecedores sejam listados, mesmo que alguns ingredientes específicos não sejam deles)
SELECT i.nome AS nome_ingrediente, f.nome AS nome_fornecedor, f.cnpj
FROM Ingrediente i
RIGHT JOIN Fornecedor f ON i.id_fornecedor = f.id_fornecedor;


-- ===================================================================================
-- CONSULTAS DE DEMONSTRAÇÃO - FUNÇÕES DE AGREGAÇÃO
-- Exemplos de consultas que utilizam funções como COUNT, AVG, SUM, MAX, MIN.
-- ===================================================================================

-- 1. Quantidade total de refeições servidas
SELECT COUNT(*) AS total_refeicoes_servidas FROM Refeicao;

-- 2. Média de valor das refeições
SELECT AVG(valor) AS media_valor_refeicoes FROM Refeicao;

-- 3. Total de refeições agrupadas por tipo (almoço, jantar)
SELECT tipo, COUNT(*) AS quantidade_por_tipo FROM Refeicao GROUP BY tipo;

-- 4. Quantidade de ingredientes distintos cadastrados por cada fornecedor
SELECT f.nome AS nome_fornecedor, COUNT(i.id_ingrediente) AS total_ingredientes_fornecidos
FROM Fornecedor f
LEFT JOIN Ingrediente i ON f.id_fornecedor = i.id_fornecedor
GROUP BY f.id_fornecedor, f.nome;

-- 5. Valor total arrecadado com refeições por dia
SELECT data, SUM(valor) AS total_arrecadado_dia FROM Refeicao GROUP BY data;

-- 6. Número de funcionários em cada setor
SELECT s.nome AS nome_setor, COUNT(f.id_funcionario) AS num_funcionarios
FROM Setor s
LEFT JOIN Funcionario f ON s.id_setor = f.id_setor
GROUP BY s.id_setor, s.nome;

-- 7. Salário médio por cargo
SELECT c.nome AS nome_cargo, AVG(c.salario_base) AS media_salarial
FROM Cargo c
GROUP BY c.id_cargo, c.nome;

-- 8. Valor máximo de refeição registrado, por tipo de refeição
SELECT tipo, MAX(valor) AS valor_maximo_refeicao FROM Refeicao GROUP BY tipo;

-- 9. Quantidade média de ingredientes em estoque (geral)
SELECT AVG(quantidade_estoque) AS media_geral_estoque_ingredientes FROM Ingrediente;

-- 10. Maior quantidade em estoque para um único ingrediente (versão alternativa do ORDER BY)
SELECT
    nome AS nome_ingrediente,
    MAX(quantidade_estoque) AS maior_quantidade_em_estoque
FROM
    Ingrediente
GROUP BY
    nome
ORDER BY
    MAX(quantidade_estoque) DESC -- Usando a função diretamente no ORDER BY para maior compatibilidade
LIMIT 1;


-- ===================================================================================
-- CONSULTAS DE DEMONSTRAÇÃO - AGRUPAMENTO E ORDENAÇÃO (GROUP BY, ORDER BY, HAVING)
-- Exemplos de consultas que agrupam dados, filtram grupos e ordenam resultados.
-- ===================================================================================

-- 1. Total de refeições por estudante, ordenado pelo total decrescente
SELECT e.nome AS nome_estudante, COUNT(r.id_refeicao) AS total_refeicoes
FROM Estudante e
JOIN Refeicao r ON e.matricula = r.id_estudante
GROUP BY e.matricula, e.nome
ORDER BY total_refeicoes DESC;

-- 2. Total de ingredientes fornecidos por cada fornecedor, ordenado pelo nome do fornecedor
SELECT f.nome AS nome_fornecedor, COUNT(i.id_ingrediente) AS total_ingredientes
FROM Fornecedor f
LEFT JOIN Ingrediente i ON f.id_fornecedor = i.id_fornecedor
GROUP BY f.id_fornecedor, f.nome
ORDER BY f.nome ASC;

-- 3. Valor médio das refeições por tipo, mostrando apenas tipos com valor médio > 3.00
SELECT tipo, AVG(valor) AS media_valor
FROM Refeicao
GROUP BY tipo
HAVING AVG(valor) > 3.00
ORDER BY media_valor DESC;

-- 4. Dias em que foram servidas mais de uma refeição, ordenado pela data
SELECT data, COUNT(id_refeicao) AS quantidade_refeicoes_dia
FROM Refeicao
GROUP BY data
HAVING COUNT(id_refeicao) > 1
ORDER BY data ASC;

-- 5. Número de funcionários por setor, mostrando apenas setores com pelo menos 1 funcionário
SELECT s.nome AS nome_setor, COUNT(f.id_funcionario) AS num_funcionarios
FROM Setor s
JOIN Funcionario f ON s.id_setor = f.id_setor
GROUP BY s.id_setor, s.nome
HAVING COUNT(f.id_funcionario) >= 1
ORDER BY num_funcionarios DESC;

-- 6. Total de refeições por tipo e por dia, ordenado por data e depois por tipo
SELECT data, tipo, COUNT(*) AS total_refeicoes
FROM Refeicao
GROUP BY data, tipo
ORDER BY data ASC, tipo ASC;

-- 7. Quantidade total em estoque por nome de ingrediente, ordenado pelo nome
SELECT nome, SUM(quantidade_estoque) AS total_estoque_ingrediente
FROM Ingrediente
GROUP BY nome
ORDER BY nome ASC;

-- 8. Cargos com mais de um funcionário, ordenado pelo total de funcionários
SELECT c.nome AS nome_cargo, COUNT(f.id_funcionario) AS total_funcionarios
FROM Cargo c
JOIN Funcionario f ON c.id_cargo = f.id_cargo
GROUP BY c.id_cargo, c.nome
HAVING COUNT(f.id_funcionario) > 0
ORDER BY total_funcionarios DESC;

-- 9. Estudantes que registraram mais de uma refeição, ordenado pelo nome do estudante
SELECT e.nome AS nome_estudante, COUNT(r.id_refeicao) AS total_refeicoes_estudante
FROM Estudante e
JOIN Refeicao r ON e.matricula = r.id_estudante
GROUP BY e.matricula, e.nome
HAVING COUNT(r.id_refeicao) > 1
ORDER BY e.nome ASC;

-- 10. Média de quantidade em estoque por fornecedor, mostrando apenas os que têm média > 20, ordenado pela média
SELECT f.nome AS nome_fornecedor, AVG(i.quantidade_estoque) AS media_estoque_por_fornecedor
FROM Fornecedor f
JOIN Ingrediente i ON f.id_fornecedor = i.id_fornecedor
GROUP BY f.id_fornecedor, f.nome
HAVING AVG(i.quantidade_estoque) > 20
ORDER BY media_estoque_por_fornecedor DESC;


-- ===================================================================================
-- CONSULTAS DE DEMONSTRAÇÃO - SUBCONSULTAS
-- Exemplos de consultas que utilizam subconsultas (queries aninhadas).
-- ===================================================================================

-- 1. Refeições feitas por estudantes que cursam 'Ciência da Computação'
SELECT r.*, e.nome AS nome_estudante
FROM Refeicao r
JOIN Estudante e ON r.id_estudante = e.matricula
WHERE r.id_estudante IN (
    SELECT matricula FROM Estudante WHERE curso = 'Ciência da Computação'
);

-- 2. Ingredientes fornecidos por fornecedores do setor 'Cozinha' (Setor do Fornecedor)
SELECT i.nome AS nome_ingrediente, f.nome AS nome_fornecedor
FROM Ingrediente i
JOIN Fornecedor f ON i.id_fornecedor = f.id_fornecedor
WHERE i.id_fornecedor IN (
    SELECT id_fornecedor FROM Fornecedor
    WHERE id_setor = (SELECT id_setor FROM Setor WHERE nome = 'Cozinha')
);

-- 3. Estudantes que fizeram refeições na data '2023-11-20'
SELECT e.nome, e.curso, e.matricula
FROM Estudante e
WHERE e.matricula IN (
    SELECT id_estudante FROM Refeicao WHERE data = '2023-11-20'
);

-- 4. Funcionários que têm algum turno definido (usando EXISTS)
SELECT f.nome, f.cpf
FROM Funcionario f
WHERE EXISTS (
    SELECT 1 FROM Turno t WHERE t.id_funcionario = f.id_funcionario
);

-- 5. Refeições cujo valor é maior que a média de valor de todas as refeições
SELECT id_refeicao, data, tipo, valor
FROM Refeicao
WHERE valor > (
    SELECT AVG(valor) FROM Refeicao
);

-- 6. Fornecedores que (ainda) não forneceram nenhum ingrediente (usando NOT IN)
SELECT nome, cnpj
FROM Fornecedor
WHERE id_fornecedor NOT IN (
    SELECT DISTINCT id_fornecedor FROM Ingrediente WHERE id_fornecedor IS NOT NULL
);
-- Alternativa com NOT EXISTS (geralmente mais performática):
-- SELECT f.nome, f.cnpj FROM Fornecedor f
-- WHERE NOT EXISTS (
-- SELECT 1 FROM Ingrediente i WHERE i.id_fornecedor = f.id_fornecedor
-- );

-- 7. Funcionários que trabalham no mesmo setor que 'Ana Lima' (excluindo a própria Ana Lima)
SELECT nome, cpf, id_setor
FROM Funcionario
WHERE id_setor = (
    SELECT id_setor FROM Funcionario WHERE nome = 'Ana Lima'
) AND nome <> 'Ana Lima';

-- 8. Turnos dos funcionários que possuem o cargo de "Cozinheiro"
SELECT t.*, f.nome AS nome_funcionario
FROM Turno t
JOIN Funcionario f ON t.id_funcionario = f.id_funcionario
WHERE t.id_funcionario IN (
    SELECT id_funcionario FROM Funcionario
    WHERE id_cargo = (SELECT id_cargo FROM Cargo WHERE nome = 'Cozinheiro')
);

-- 9. Refeições que estão associadas a um cardápio cuja descrição contenha a palavra 'arroz'
SELECT r.*
FROM Refeicao r
WHERE r.id_refeicao IN (
    SELECT id_refeicao FROM Cardapio
    WHERE descricao LIKE '%arroz%'
);

-- 10. Ingredientes cuja quantidade em estoque é menor que a média de estoque de todos os ingredientes
SELECT nome, quantidade_estoque
FROM Ingrediente
WHERE quantidade_estoque < (
    SELECT AVG(quantidade_estoque) FROM Ingrediente
);

-- ===================================================================================
-- CONSULTAS DE DEMONSTRAÇÃO - OPERAÇÕES BÁSICAS DE MANIPULAÇÃO (INSERT, UPDATE, DELETE)
-- Exemplos de comandos DML para inserir, atualizar e remover dados.
-- É RECOMENDADO EXECUTAR ESTAS OPERAÇÕES EM UM AMBIENTE DE TESTE.
-- ===================================================================================

SET SQL_SAFE_UPDATES = 0; -- Desabilita o modo de atualizações seguras para esta seção

-- 1. INSERT: Adicionar um novo estudante.
INSERT INTO Estudante (matricula, nome, curso, situacao_academica, cpf, data_nascimento) VALUES
('2024000001', 'Carlos Nobre', 'Sistemas de Informação', 'Regular', '101.202.303-04', '2002-07-25');
SELECT * FROM Estudante WHERE matricula = '2024000001'; -- Verifica inserção

-- 2. INSERT: Adicionar um novo cargo (deixando o id_cargo ser gerado pelo AUTO_INCREMENT).
INSERT INTO Cargo (nome, salario_base, beneficios) VALUES
('Estagiário de TI', 1200.00, 'Auxílio Transporte, Seguro de Vida');
SELECT * FROM Cargo WHERE nome = 'Estagiário de TI'; -- Verifica inserção

-- 3. INSERT: Adicionar um novo setor.
INSERT INTO Setor (nome, descricao) VALUES
('Manutenção Predial', 'Responsável por reparos e manutenção das instalações');
SELECT * FROM Setor WHERE nome = 'Manutenção Predial'; -- Verifica inserção

-- 4. UPDATE: Atualizar o telefone do fornecedor 'Carnes Premium'.
UPDATE Fornecedor
SET telefone = '(82) 8888-5555'
WHERE nome = 'Carnes Premium'; -- Esta linha causava o erro 1175. Agora deve funcionar.
SELECT * FROM Fornecedor WHERE nome = 'Carnes Premium'; -- Verifica atualização

-- 5. UPDATE: Aumentar o salário base do cargo 'Cozinheiro' em 10%.
UPDATE Cargo
SET salario_base = salario_base * 1.10
WHERE nome = 'Cozinheiro';
SELECT * FROM Cargo WHERE nome = 'Cozinheiro'; -- Verifica atualização

-- 6. UPDATE: Mudar a situação acadêmica do estudante 'João Silva' para 'Trancado'.
UPDATE Estudante
SET situacao_academica = 'Trancado'
WHERE nome = 'João Silva' AND matricula = '2023001234'; -- Usa PK, não deveria ter problema com safe mode.
SELECT * FROM Estudante WHERE matricula = '2023001234'; -- Verifica atualização

-- 7. DELETE: Remover um turno específico.
-- Para segurança e demonstração, inserimos um turno e depois o removemos.
INSERT INTO Turno (horario_inicio, horario_fim, id_funcionario) VALUES ('00:00:00', '01:00:00', 101);
SET @last_turno_id_demo = LAST_INSERT_ID(); -- Captura o ID do turno inserido para demonstração
SELECT * FROM Turno WHERE id_turno = @last_turno_id_demo; -- Verifica inserção
DELETE FROM Turno WHERE id_turno = @last_turno_id_demo; -- Usa PK, não deveria ter problema com safe mode.
SELECT * FROM Turno WHERE id_turno = @last_turno_id_demo; -- Verifica remoção (deve retornar vazio)

-- 8. DELETE: Remover um ingrediente específico, por exemplo, 'Alface'.
-- O ingrediente 'Alface' tem id_ingrediente = 4 nos dados de exemplo.
DELETE FROM Ingrediente
WHERE id_ingrediente = 4; -- Usa PK, não deveria ter problema com safe mode.
SELECT * FROM Ingrediente WHERE id_ingrediente = 4; -- Verifica remoção

-- 9. INSERT: Adicionar um novo ingrediente que será removido em seguida para demonstração.
INSERT INTO Ingrediente (nome, quantidade_estoque, data_validade, id_fornecedor) VALUES
('Tempero Y', 15.0, '2026-01-01', 2);
SET @last_ingrediente_id_demo = LAST_INSERT_ID(); -- Captura o ID para demonstração
SELECT * FROM Ingrediente WHERE id_ingrediente = @last_ingrediente_id_demo; -- Verifica

-- 10. DELETE: Remover o 'Tempero Y' inserido no passo anterior para demonstração.
DELETE FROM Ingrediente WHERE id_ingrediente = @last_ingrediente_id_demo; -- Usa PK, não deveria ter problema com safe mode.
SELECT * FROM Ingrediente WHERE id_ingrediente = @last_ingrediente_id_demo; -- Verifica (deve retornar vazio)

SET SQL_SAFE_UPDATES = 1; -- Reabilita o modo de atualizações seguras (opcional, mas boa prática)
