class Librarians::SessionsController < Devise::SessionsController
  def create
    super do |resource|
      if resource.must_change_password
        sign_out resource
        session[:librarian_id] = resource.id
        redirect_to edit_librarian_password_change_path and return
      end
    end
  end

  def password_change
    @librarian = Librarian.find(session[:librarian_id])
  end

  def password_update
    @librarian = Librarian.find(session[:librarian_id])
    if @librarian.update(password_params.merge(must_change_password: false))
      session[:librarian_id] = nil
      redirect_to new_librarian_session_path, notice: 'Senha alterada com sucesso, faça login'
    else
      render :password_change
    end
  end

  private

  def password_params
    params.require(:librarian).permit(:password, :password_confirmation)
  end

end
