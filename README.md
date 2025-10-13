# Repositório Oficial - Salesforce OFSA

Este repositório é a fonte central da verdade para o código-fonte e metadados da organização Salesforce da Ourofino Saúde Animal.

---

## 1. Objetivo

Estabelecer um ambiente de desenvolvimento colaborativo, seguro e bem governado, focado em rastreabilidade, qualidade de código e estabilidade dos nossos ambientes.

---

## 2. Guia de Início Rápido (Onboarding)

Siga os passos abaixo para configurar seu ambiente de desenvolvimento local.

### Pré-requisitos Essenciais:
- **VS Code** com o [Salesforce Extension Pack](https://marketplace.visualstudio.com/items?itemName=salesforce.salesforce-vscode-slds)
- **Salesforce CLI (`sf`)**
- **Git**
- **Node.js** (que inclui o **NPM**)
- **JDK (Java Development Kit)** (versão 11 ou superior)

### Passo 1: Configurar a Chave SSH para o GitHub

O acesso a este repositório é feito exclusivamente via SSH.

1.  **Gere uma Chave SSH:**
    No seu terminal, execute o comando abaixo, substituindo pelo seu email, e siga as instruções. Crie uma senha (`passphrase`) para proteger sua chave.
    ```bash
    ssh-keygen -t ed25519 -C "seu_email@exemplo.com"
    ```

2.  **Adicione a Chave ao GitHub:**
    - Copie sua chave pública: `clip < ~/.ssh/id_ed25519.pub`
    - No GitHub, vá para **Settings > SSH and GPG keys > New SSH key**, dê um título e cole a chave.

### Passo 2: Clonar e Configurar o Projeto

1.  **Clone o Repositório:**
    Use o endereço SSH para clonar o projeto.
    ```bash
    git clone git@github.com:OFSA-Org/Salesforce.git
    ```

2.  **Instale as Ferramentas:**
    Navegue para a pasta do projeto e instale as dependências de desenvolvimento.
    ```bash
    cd Salesforce
    npm install
    ```

3.  **Autentique na sua Sandbox:**
    Conecte seu projeto a uma sandbox de desenvolvimento.
    ```bash
    sf org login web --set-default-dev-hub --alias NOME_DA_SUA_SANDBOX
    ```

---

## 3. Padrões de Desenvolvimento Obrigatórios

Para garantir a governança, todo o trabalho deve seguir os padrões abaixo.

- **Nomenclatura de Branch:** Use os prefixos `feat/`, `fix/`, `chore/` ou `docs/` para trabalho ativo, e `archived/` para branches inativas. O nome deve conter os números dos tickets (ex: `feat/123456_98765`).

- **Mensagens de Commit:** Todas as mensagens de commit devem seguir o padrão **Conventional Commits**. A estrutura é simples: `<tipo>: <descrição>`. O `<tipo>` descreve a intenção da sua alteração, ajudando a manter o histórico claro e auditável.

    - **`feat`**: Para uma **nova funcionalidade**.
      - *Exemplo:* `feat: Adiciona objeto de Solicitação de Governança`

    - **`fix`**: Para a **correção de um bug**.
      - *Exemplo:* `fix: Corrige regra de validação do status para permitir nulos`

    - **`docs`**: Para **alterações na documentação**.
      - *Exemplo:* `docs: Atualiza o README com o guia de setup`

    - **`style`**: Para **alterações de formatação** que não mudam a lógica do código.
      - *Exemplo:* `style: Formata classes Apex segundo as regras do Prettier`

    - **`refactor`**: Para **refatoração de código** sem adicionar funcionalidades ou corrigir bugs.
      - *Exemplo:* `refactor: Otimiza a query de busca de Contatos`

    - **`test`**: Para **adição ou correção de testes** automatizados.
      - *Exemplo:* `test: Cria classe de teste para o objeto Solicitacao de Governanca`

    - **`chore`**: Para **tarefas de manutenção** do repositório.
      - *Exemplo:* `chore: Atualiza dependências de desenvolvimento via npm`

- **Uso de Labels nos Pull Requests:** Utilize as labels `Status: ...`, `Tipo: ...` e `Prioridade: ...` para classificar seu PR adequadamente no GitHub.

