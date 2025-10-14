# Ambiente OFSA - VISUM DIGITAL
* Instalar extensões Salesforce do VS Code [Salesforce Extension Pack](https://marketplace.visualstudio.com/items?itemName=salesforce.salesforcedx-vscode)
* Possuir [SFDX](https://developer.salesforce.com/tools/sfdxcli) instalado
* Autenticar org de desenvolvimento

# Modelos de desenvolvimento
## Padronização de desenvolvimento
- Criar métodos pequenos e hiper especializados, sempre que possível evitar blocos de código com mais de 50 linhas
- Não subir  outros ambiente debugs desnecessários, lembre-se que o log será lido caso um erro ocorra:
    - Pode se fazer necessário transmitir algumas informações durante o processamento, como por exemplo, erros de trycatch:
        ``` Java
        public class myClass{
            public static void mYMethod(Case caseRecord){
                try{
                    caseRecord.status = 'Done';

                    update caseRecord;
                }catch(Exception e) {
                    System.debug('myClass.mYMethod erro ao realizar updade do registro de caso: ' + e);
                }
            }
        }
        ```
    - Se realmente for necessário um debug como "checkpoint", sinalizar ele de forma clara:
        ``` Java
        public class myClass{
            public static void mYMethod(Account acctRecord){
                // Errado
                if(acctRecord == null){
                    System.debug('Passou aqui');
                }

                // Correto
                if(acctRecord == null){
                    System.debug('myClass.mYMethod: acctRecord == null, trativa iniciada.');
                    /* ... */
                }
            }
        }
        ```
        Dessa forma ao analisar um log, fica claro onde está o checkpoint informado para quem não tem familiaridade com o código.
- Sempre criar o arquivo `xml` da história seguindo o caminho `./manifest/sprints/sprint-{número sprint, ex 001}/{número história}.xml`. É possível utilizar o wizard de criação de registro utilizando o comando `npm run createNewManifest` no terminal.
- Por padrão, a extensão Prettier só irá funcionar caso arquivos possuam a anotação `@format` no início do arquivo

## Classes de teste
- Todas as classes devem ter uma cobertura mínima de 85%
- Sempre que possível utilizar o método de `@TestSetup` para padronização de massa de teste: 
```Java
    @isTest
    public class myClass {
        @TestSetup
        static void makeData() {
            /* ... */
        }
    
        @isTest
        static void myTest() {
            /* ... */
        }
    }
```

## Nomeclaturas
### Prefixos
* Classes do Apex:
    * Sucesso do cliente: ```CS_```
    * Flow (classes invocadas por fluxos): ```Flow_```
    * Processo assíncrono com Newcon: ```AP_```
    * Utilização para comunicação via WhatsApp: ```WPP_```
    * Classes de API REST/WebHook ```REST_```

### Sufixos
* Classes do Apex:
    * Classes de teste: ```_TST```
    * Automações ```_Batch```
    * Classes que gerem registros para teste ```_Mock```

# Configuração de ambiente

## Parametrização de ambiente local
* Na raiz do projeto criar o arquivo [./.env](./.env), seguindo os exemplos no arquivo [./.env.example](./.env.example)
    * HOMOL_ALIAS: Alias local da org de homologação do Salesforce para execução de scripts 

## Itens extra de configuração de ambiente
* Instalar [JDK 17](https://www.oracle.com/java/technologies/downloads/) e configurado com o apontamento correto nas configurações do VS Code:
    ```
    "salesforcedx-vscode-apex.java.home": "C:/Program Files/Java/jdk-17.0.4.1"
    ```
* Configurar JSON de configurações do VS-Code para guardar cobertura de classes:
    ```
    "salesforcedx-vscode-core.retrieve-test-code-coverage": true
    ```
* Instalar a última versão do [Node.js](https://nodejs.org/en/) (não LTS)
* Instalar dependências do Node.js `npm i` no terminal na pasta do projeto
* Para executar o servidor local de LWC/Aura, executar script no terminal como administrador do sistema:
    ```
    npm install --global node-gyp
    sfdx plugins:install @salesforce/lwc-dev-server
    ```
    <!-- npm install --global --production windows-build-tools@4.0.0 -->
    <!-- * A instalação da biblioteca windows-build-tools demora, muito, seja paciente. -->
## Scripts
### Teste de deploy
* Executar teste de deploy: ``npm deploy:executeTest``
    * Gera um exemplo de comando SFDX para execução no terminal, o comando pode ser utilizado como base para realizar deploy em outros ambientes, segue o exemplo ``sfdx force:source:deploy --targetusername="${orgAlias}" --manifest="${manifestFile}" --testlevel="RunLocalTests" --checkonly``: 
        * orgAlias: utiliza o valor de HOMOL_ALIAS nas variáveis de ambiente
        * manifestFile: script irá solicitar este valor, é o caminho do arquivo xml que será utilizado para realizar o deploy no ambiente
    * --testlevel: Define os níveis de testes que serão realializados ao realizar o deploy, recomendado sempre buscar utilizar o valor ``RunL