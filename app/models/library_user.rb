class LibraryUser < ApplicationRecord
    require 'cpf_cnpj'

    has_many :loans

    validates :full_name, :cpf, :phone, :email, :loan_password, presence: true
    validates :cpf, uniqueness: true
    validates :email, uniqueness: true

    before_validation :generate_loan_password, on: :create

    private

    def generate_loan_password
        self.loan_password ||= SecureRandom.alphanumeric(8)
    end
end
