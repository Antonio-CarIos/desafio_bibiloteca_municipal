class Book < ApplicationRecord
  belongs_to :category
  validates :author, :title, :status, :category_id, presence: true

  STATUSES = %w[disponível emprestado]
  validates :status, inclusion: { in: STATUSES }
end
