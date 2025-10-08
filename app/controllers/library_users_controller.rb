class LibraryUsersController < ApplicationController
  before_action :authenticate_librarian!
  before_action :set_user, only: %i[show edit update destroy]

  def index
    if params[:q].present?
      query = "%#{params[:q].downcase}%"
      @library_users = LibraryUser.where("LOWER(full_name) LIKE ? OR cpf LIKE ?", query, params[:q])
    else
      @library_users = LibraryUser.all
    end
  end

  def new
    @library_user = LibraryUser.new
  end

  def create
    @library_user = LibraryUser.new(user_params)
    if @library_user.save
      UserMailer.send_loan_password(@library_user).deliver_now
      redirect_to library_users_path, notice: 'Usuário criado e senha enviada'
    else
      render :new
    end
  end

  def show
  end

  def edit
  end

  def update
    if @library_user.update(user_params)
      redirect_to library_users_path, notice: 'Usuário atualizado'
    else
      render :edit
    end
  end

  def destroy
    @library_user = LibraryUser.find(params[:id])
    @library_user.destroy
    redirect_to library_users_path, notice: 'Usuário removido'
  end

  def confirm_destroy
    @library_user = LibraryUser.find(params[:id])
  end

  private

  def set_user
    @library_user = LibraryUser.find(params[:id])
  end

  def user_params
    params.require(:library_user).permit(:full_name, :cpf, :phone, :email)
  end
end
