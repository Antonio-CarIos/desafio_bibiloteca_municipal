class BooksController < ApplicationController
  before_action :authenticate_librarian!
  before_action :set_book, only: %i[show edit update destroy]

  def index
    if params[:q].present?
      query = "%#{params[:q].downcase}%"
      @books = Book.where("LOWER(title) LIKE ? OR LOWER(author) LIKE ?", query, query)
    else
      @books = Book.all
    end
  end

  def show
  end

  def new
    @book = Book.new
    @categories = Category.all
  end

  def create
    @book = Book.new(book_params)
    if @book.save
      redirect_to books_path, notice: 'Livro criado'
    else
      @categories = Category.all
      render :new
    end
  end

  def edit
    @categories = Category.all
  end

  def update
    if @book.update(book_params)
      redirect_to books_path, notice: 'Livro atualizado'
    else
      @categories = Category.all
      render :edit
    end
  end

  def destroy
    @book.destroy
    redirect_to books_path, notice: 'Livro removido com sucesso'
  end

  def confirm_destroy
    @book = Book.find(params[:id])
  end

  private

  def set_book
    @book = Book.find(params[:id])
  end

  def book_params
    params.require(:book).permit(:author, :title, :status, :observations, :category_id)
  end
end
