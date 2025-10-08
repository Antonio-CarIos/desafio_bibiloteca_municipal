# 📚 Biblioteca Municipal de Mossoró

Sistema web desenvolvido como parte de um **desafio técnico** para concorrer a uma **vaga de estágio**.  
A aplicação permite gerenciar empréstimos de livros, cadastro de usuários da biblioteca, controle de categorias e muito mais.

## 🛠️ Tecnologias Utilizadas

- **Ruby on Rails** `8.0.3`
- **Ruby** `3.3.7`
- **Tailwind CSS** (utilizado para a estilização de todas as views)

## 📦 Gems Utilizadas

- `devise` – para autenticação de bibliotecários
- `rails-i18n` – tradução das mensagens para o português
- `cpf_cnpj` – validação de CPF nos cadastros
- `sidekiq` – processamento assíncrono com Redis

## 🚀 Como Rodar o Projeto

### 1. Clone o repositório

```bash
git clone https://github.com/seu-usuario/seu-repo.git
cd seu-repo
bundle install
rails db:create db:migrate db:seed
rails server
```