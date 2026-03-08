# AGENTS.md

## Contexto do Projeto
- Projeto: `sistema-autenticacao`
- Tipo: API de autenticação
- Linguagem/IDE: Delphi 10.2.3 (Tokyo)
- Framework HTTP: Horse
- Documentação OpenAPI: GBSwagger

## Objetivo
Construir e manter uma API REST de autenticação com foco em:
- login seguro
- emissão/validação de token
- organização modular
- documentação Swagger sempre atualizada

## Diretrizes Técnicas
- Compatibilidade obrigatória com Delphi 10.2.3.
- Evitar recursos de versões mais novas do compilador.
- Manter código em units pequenas e coesas.
- Priorizar tratamento explícito de exceções e retorno HTTP adequado.

## Estrutura de Pastas
- `src/route`
Responsável pelo registro geral das rotas da API.
- `src/controller`
Responsável por receber a request e validar os dados de entrada.
- `src/model`
Responsável pelo acesso a dados e operações de banco.
- `src/services`
Responsável pelas regras de negócio.
- `src/util`
Responsável por funções utilitárias e helpers gerais.
- `src/database`
Responsável pelas classes base e regras de acesso ao banco de dados.
- `modules/`
Contém pacotes/dependências utilizados no projeto (não versionar no Git).

## Convenções de Rotas
- Prefixo base: `/api`
- Versão na rota: `/v1`
- Endpoints de autenticação em `/api/v1/auth`
- Rotas mínimas esperadas:
  - `POST /api/v1/auth/login`
  - `POST /api/v1/auth/refresh`
  - `POST /api/v1/auth/validate`

## Segurança
- Nunca salvar senha em texto puro.
- Usar hash forte com salt.
- Token com expiração curta e validação de assinatura.
- Não expor stacktrace em produção.
- Mensagens de erro de autenticação devem ser genéricas.

## Padrão de Resposta
- Idioma obrigatório das respostas: Português do Brasil (pt-BR).
- Sucesso:
  - status HTTP coerente (`200`, `201`, etc.)
  - JSON com dados essenciais
- Erro:
  - status HTTP correto (`400`, `401`, `403`, `404`, `422`, `500`)
  - JSON com `code`, `message` e, quando aplicável, `details`

## Swagger (GBSwagger)
- Toda rota pública deve ter documentação.
- Definir schemas de request/response.
- Informar exemplos de payload.
- Atualizar documentação no mesmo PR/commit da rota.

## Boas Práticas de Implementação
- `route` apenas registra endpoints e middlewares.
- `controller` valida entrada e orquestra chamadas de serviço.
- `services` concentra regra de negócio.
- `model` não deve conter regra de negócio.
- `database` centraliza conexão, transação e infraestrutura de acesso ao banco.
- `util` deve conter apenas funções reutilizáveis e genéricas.

## Qualidade e Testes
- Testar fluxos principais:
  - login válido
  - login inválido
  - token expirado
  - token inválido
- Para novas funcionalidades, adicionar ao menos teste de caso feliz e caso de erro.

## Observações para Agentes
- Ao criar novas rotas Horse, registrar também no Swagger.
- Ao alterar contratos JSON, atualizar controller, service e documentação.
- Respeitar a separação de responsabilidades entre `route`, `controller`, `services`, `model`, `util` e `database`.
- Manter naming consistente em português ou inglês, sem misturar no mesmo módulo.
