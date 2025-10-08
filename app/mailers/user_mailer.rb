class UserMailer < ApplicationMailer
  default from: 'biblioteca@seudominio.com'

  def send_loan_password(user)
    @user = user
    mail(to: @user.email, subject: 'Sua senha de empréstimo')
  end
end
