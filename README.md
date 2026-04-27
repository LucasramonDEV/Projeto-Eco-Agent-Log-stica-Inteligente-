# 🚀 Eco-Agent: Logística Inteligente com Salesforce

Este projeto demonstra uma solução de rastreio de pedidos integrada, utilizando o poder do **Salesforce Apex** e **Lightning Web Components (LWC)** para consumir dados em tempo real de uma API externa.

## 🧠 Arquitetura da Solução
A solução foi desenhada para ser escalável e compatível com a nova era de IA do Salesforce (**Agentforce**):

- **Apex Service Layer:** Classe `LogisticsAgentService` que gerencia Callouts REST, utilizando tratamento de exceções e parsing de JSON dinâmico.
- **Anotações Híbridas:** Implementação de `@InvocableMethod` para compatibilidade com Agentforce/Flows e `@AuraEnabled` para interface visual.
- **Frontend (LWC):** Componente reativo que permite ao usuário final consultar status de pedidos sem sair da plataforma.
- **Mock Integration:** Integração com Postman Mock Server para simular um ambiente de logística real.

## 🛠️ Tecnologias e Habilidades
- **Apex:** Callouts, JSON Deserialization, Invocable Methods.
- **LWC:** Lifecycle hooks, @track decorators, Apex imperative calling.
- **Ferramentas:** VS Code, Salesforce CLI, Git, Postman.
- **Segurança:** Configuração de Remote Site Settings e segurança de API Keys.

## 📈 Como Testar
1. O componente `ecoLogisticsTracker` pode ser adicionado a qualquer Home Page ou App Page.
2. Ao clicar em "Rastrear", o sistema busca dados em tempo real no servidor externo configurado.

---
Desenvolvido por [Lucas Ramon](https://github.com/LucasramonDEV) - Especialista Salesforce em formação com 9 Superbadges.
