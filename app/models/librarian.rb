class Librarian < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  validates :name, presence: true

  after_create :set_must_change_password

  def set_must_change_password
    update_column(:must_change_password, true)
  end

  def password_required?
    super && !must_change_password
  end

end
