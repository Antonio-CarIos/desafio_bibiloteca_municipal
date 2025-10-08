class DashboardController < ApplicationController
  before_action :authenticate_librarian!

  def index
    @total_books = Book.count
    @available_books = Book.where(status: 'disponível').count
    @borrowed_books = Book.where(status: 'emprestado').count

    @total_users = LibraryUser.count
    @total_loans = Loan.count
    @active_loans = Loan.active.count
    @overdue_loans = Loan.overdue.count
  end
end
