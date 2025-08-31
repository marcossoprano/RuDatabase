
# Sistema de Gerenciamento do RU da UFAL

Este projeto contém o banco de dados e scripts de manipulação para o Sistema de Gerenciamento do Restaurante Universitário (RU) da Universidade Federal de Alagoas (UFAL).

## Estrutura do Projeto

```
Sistema de  Gerenciamento do RU da UFAL (2).pdf
bancopronto/
  dumps/
    Dump20250523.sql
    insertsEconsultas.sql
```

- **Sistema de Gerenciamento do RU da UFAL (2).pdf**: Documento com especificações do sistema.
- **bancopronto/dumps/Dump20250523.sql**: Dump completo do banco de dados MySQL, incluindo estrutura das tabelas e dados de exemplo.
- **bancopronto/dumps/insertsEconsultas.sql**: Script com comandos de inserção de dados iniciais, exemplos de consultas (SELECT, JOIN, GROUP BY, HAVING, etc.), e operações básicas de manipulação (INSERT, UPDATE, DELETE).

## Tabelas do Banco de Dados

O banco de dados `ruufal` possui as seguintes tabelas principais:

- **setor**: Setores do RU (ex: Cozinha, Hortifruti, Limpeza, Manutenção Predial).
- **cargo**: Cargos dos funcionários (ex: Cozinheiro, Nutricionista, Auxiliar de Limpeza, Estagiário de TI).
- **funcionario**: Funcionários do RU, vinculados a cargos e setores.
- **turno**: Turnos de trabalho dos funcionários.
- **estudante**: Estudantes que utilizam o RU.
- **refeicao**: Refeições servidas, vinculadas a estudantes.
- **cardapio**: Cardápios das refeições.
- **fornecedor**: Fornecedores de ingredientes, vinculados a setores.
- **ingrediente**: Ingredientes fornecidos, vinculados a fornecedores.

## Como Utilizar

1. **Restaurar o banco de dados**  
   Importe o arquivo [bancopronto/dumps/Dump20250523.sql](bancopronto/dumps/Dump20250523.sql) em seu servidor MySQL para criar as tabelas e popular com dados de exemplo.

   ```sh
   mysql -u <usuario> -p < bancopronto/dumps/Dump20250523.sql
   ```

2. **Executar scripts de manipulação e consultas**  
   Use o arquivo [bancopronto/dumps/insertsEconsultas.sql](bancopronto/dumps/insertsEconsultas.sql) para inserir novos dados, realizar consultas de demonstração e testar operações de manipulação (INSERT, UPDATE, DELETE).

   ```sh
   mysql -u <usuario> -p ruufal < bancopronto/dumps/insertsEconsultas.sql
   ```

## Exemplos de Consultas

O arquivo [`bancopronto/dumps/insertsEconsultas.sql`](bancopronto/dumps/insertsEconsultas.sql) inclui exemplos de:

- Junções entre tabelas (INNER JOIN, LEFT JOIN, RIGHT JOIN)
- Funções de agregação (COUNT, AVG, SUM, MAX, MIN)
- Agrupamento e ordenação (GROUP BY, ORDER BY, HAVING)
- Subconsultas (queries aninhadas)
- Operações básicas de manipulação (INSERT, UPDATE, DELETE)

## Observações

- O projeto é voltado para fins acadêmicos e demonstração.
- Recomenda-se executar operações de manipulação (UPDATE, DELETE) em ambiente de teste.
- O dump foi gerado com MySQL 8.0.42, mas pode ser compatível com versões superiores.

## Licença

Este projeto é de uso acadêmico e não possui licença específica.

---

**Autor:**  
Universidade Federal de Alagoas (UFAL)  
Marcos Ryan de Freitas Silva, aluno do Instituto de Computação na Universidade Federal de Alagoas  
Projeto de Banco de Dados
