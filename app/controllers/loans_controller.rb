class LoansController < ApplicationController
  before_action :authenticate_librarian!
  before_action :set_loan, only: %i[show   destroy return]

  def index
    if params[:q].present?
      query = "%#{params[:q].downcase}%"
      @loans = Loan.joins(:library_user, :book)
                   .where("LOWER(library_users.full_name) LIKE ? OR LOWER(books.title) LIKE ?", query, query)
    else
      @loans = Loan.all
    end
  end

  def new
    @loan = Loan.new
    @books = Book.where(status: 'disponível')
  end

  def create
    @loan = Loan.new(loan_params)

    if (user = LibraryUser.find_by(cpf: params[:loan][:user_cpf])).nil?
      user = LibraryUser.new(
        full_name: params[:loan][:user_name],
        cpf: params[:loan][:user_cpf],
        phone: params[:loan][:user_phone],
        email: params[:loan][:user_email]
      )
      unless user.save
        @books = Book.where(status: 'disponível') # <- ADICIONADO
        flash.now[:alert] = "Não foi possível criar usuário: #{user.errors.full_messages.join(', ')}"
        return render :new
      end
    end

    if user.loan_password != params[:loan][:loan_password]
      @books = Book.where(status: 'disponível') # <- ADICIONADO
      flash.now[:alert] = 'Senha de empréstimo inválida'
      return render :new
    end

    @loan.library_user = user
    @loan.librarian = current_librarian
    @loan.loan_date = Date.current
    @loan.return_date = Loan.compute_due_date(Date.current)

    if @loan.save
      @loan.book.update(status: 'emprestado')
      redirect_to loans_path, notice: 'Empréstimo realizado'
    else
      @books = Book.where(status: 'disponível') # <- ADICIONADO
      render :new
    end
  end


  def show
  end

  def destroy
    @loan.book.update(status: 'disponível') if @loan.returned_at.nil?
    @loan.destroy
    redirect_to loans_path, notice: 'Empréstimo removido'
  end

  def return
    if @loan.returned_at.nil?
      @loan.update(returned_at: Date.current)
      @loan.book.update(status: 'disponível')
    end
    redirect_to loans_path, notice: 'Livro devolvido'
  end

  private

  def set_loan
    @loan = Loan.find(params[:id])
  end

  def loan_params
    params.require(:loan).permit(:book_id)
  end
end
