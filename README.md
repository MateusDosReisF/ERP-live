# Simplis ERP

Sistema de gestão (ERP) multiempresa em PHP, com PDV, estoque, financeiro, ordens de serviço, restaurante e emissão de NF-e/NFC-e.

> **Aviso:** esta é uma base para estudo e desenvolvimento. Leia [Antes de usar em produção](#antes-de-usar-em-produção).

## Funções

- **Vendas:** PDV, venda rápida, pedidos, orçamentos, caixas e entregas
- **Estoque:** produtos, categorias, reposição, saída, inventário e entrada por XML
- **Financeiro:** contas a pagar e receber, lançamentos, despesas, retiradas e DRE
- **Fiscal:** NF-e, NFC-e, notas avulsas e DANFE
- **Serviços:** ordem de serviço, técnicos, laboratório e agenda
- **Restaurante:** mesas, pedidos para a cozinha e entregas
- **Administração:** empresas, planos, permissões e boletos

## Requisitos

- PHP 7.4 ou 8.1 com as extensões `intl`, `mbstring`, `curl`, `mysqli`, `gd`, `soap`, `zip` e `openssl`
- MySQL ou MariaDB (o XAMPP atende)

O sistema usa CodeIgniter 4.1.3. As dependências já estão no repositório; não é preciso rodar o Composer.

## Instalação

1. Copie `.env.example` para `.env` e ajuste os dados do banco.
2. Crie o banco e importe a estrutura:
   ```
   mysql -u root -e "CREATE DATABASE db_erpsistemas CHARACTER SET utf8"
   mysql -u root db_erpsistemas -e "source app/Database/estrutura_reconstruida.sql"
   ```
3. Carregue os dados iniciais, nesta ordem:
   ```
   php spark db:seed AutoInsertDev
   mysql -u root --default-character-set=utf8 db_erpsistemas -e "source app/Database/dados_padrao_empresa_1.sql"
   ```
4. Inicie o sistema e abra http://localhost:8080:
   ```
   php spark serve
   ```

No XAMPP para Windows, use `C:\xampp\php\php.exe` e `C:\xampp\mysql\bin\mysql.exe` se os comandos não forem encontrados.

### Acessos de demonstração

| Perfil | Usuário | Senha |
|---|---|---|
| Empresa | `empresa` | `123` |
| Administrador | `admin` | `123` |

## Configuração opcional (`.env`)

- `juno.*`: chaves da API de boletos. O código aponta para o ambiente de testes.
- `responsavelTecnico.*`: e-mail e telefone informados na NF-e/NFC-e.

O certificado digital e o CSC são cadastrados nas telas do sistema.

## Antes de usar em produção

- As senhas dos usuários são gravadas em texto puro. Use hash (`password_hash`).
- A proteção CSRF está desligada em `app/Config/Filters.php`.
- Troque as senhas de demonstração e use `CI_ENVIRONMENT = production`.
- Publique somente a pasta `public/` no servidor web.
- A estrutura do banco foi reconstruída a partir dos models e não tem chaves estrangeiras.
- A emissão de NF-e/NFC-e e os boletos não foram testados nesta versão. Revise as regras fiscais.
- Os dados iniciais trazem só o município de Palmas/TO.

## Licenças de terceiros

O arquivo `LICENSE` é a licença MIT do CodeIgniter. As bibliotecas em `app/ThirdParty` e `public/theme` têm licenças próprias.
