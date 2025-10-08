# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

user = LibraryUser.create!(
  full_name: 'Usuário Atrasado',
  cpf: '00000000000',
  phone: '84999999999',
  email: 'atrasado@example.com',
  loan_password: '123456'
)

book = Book.create!(
  title: 'O Corvo',
  author: 'Edgar Allan Poe',
  category: Category.first || Category.create!(name: 'Teste'),
  status: 'emprestado'
)

Loan.create!(
  book: book,
  library_user: user,
  librarian: Librarian.first,
  loan_date: 10.days.ago,
  return_date: 5.days.ago,
  returned_at: Date.current # devolvido hoje (5 dias de atraso)
)

