🏭 Projeto Banco de Dados - Metalurgia
Este projeto consiste na modelagem e implementação de um banco de dados relacional para gerenciar clientes, máquinas, pedidos e itens produzidos em uma empresa de metalurgia.
O objetivo é simular um ambiente real de produção, garantindo o relacionamento entre entidades e boas práticas de normalização.
✨ Projeto desenvolvido com amor e carinho, para consolidar meus estudos em banco de dados.
📌 Funcionalidades
✅ Criação do banco de dados metalurgia
✅ Tabelas relacionadas:
clientes → cadastro de clientes com e-mail único
maquinas → registro de máquinas utilizadas na produção
pedidos → controle de pedidos com data e cliente associado
itens_pedido → peças produzidas em cada pedido vinculadas à máquina responsável
✅ Inserção de dados de exemplo
✅ Consultas SQL para relatórios (ex: pedidos por cliente)

✅ Atualização de registros

✅ Exclusão segura respeitando chaves estrangeiras

🗂 Estrutura do Banco
erDiagram
    CLIENTES ||--o{ PEDIDOS : "realiza"
    PEDIDOS ||--o{ ITENS_PEDIDO : "possui"
    MAQUINAS ||--o{ ITENS_PEDIDO : "produz"

    CLIENTES {
        int id_cliente PK
        varchar nome_cliente
        varchar email_cliente
    }

    MAQUINAS {
        int id_maquina PK
        varchar nome_maquina
    }

    PEDIDOS {
        int id_pedido PK
        date data_pedido
        int id_cliente FK
    }

    ITENS_PEDIDO {
        int id_item_pedido PK
        int id_pedido FK
        varchar peca_produzida
        int id_maquina FK
    }

⚙️ Tecnologias Utilizadas
MySQL (ou MariaDB)
SQL (DDL e DML)
📊 Exemplos de Consultas
🔎 Pedidos da Construtora Alfa
SELECT
    p.id_pedido,
    p.data_pedido,
    c.nome_cliente,
    ip.peca_produzida,
    m.nome_maquina
FROM pedidos AS p
JOIN clientes AS c ON p.id_cliente = c.id_cliente
JOIN itens_pedido AS ip ON p.id_pedido = ip.id_pedido
JOIN maquinas AS m ON ip.id_maquina = m.id_maquina
WHERE c.nome_cliente = 'Construtora Alfa';
📝 Atualização de cliente
UPDATE clientes
SET email_cliente = 'financeiro@beta.com'
WHERE id_cliente = 2;
❌ Exclusão de pedido com segurança
DELETE FROM itens_pedido WHERE id_pedido = 3;
DELETE FROM pedidos WHERE id_pedido = 3;
🚀 Como Executar
Clone este repositório:
git clone https://github.com/SEU_USUARIO/NOME_REPOSITORIO.git
Acesse seu servidor MySQL e rode o script SQL (metalurgia.sql).
Execute as consultas para testar o banco.
👨‍💻 Autor
Projeto desenvolvido por João Suzart
💡Feito com amor, carinho e dedicação ❤️
