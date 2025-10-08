class Loan < ApplicationRecord
  belongs_to :book
  belongs_to :library_user
  belongs_to :librarian

  validates :loan_date, :return_date, presence: true

  

  scope :active, -> { where(returned_at: nil) }
  scope :overdue, -> { active.where('return_date < ?', Date.current) }

  def self.compute_due_date(from_date)
    days_to_go = 15
    date = from_date
    while days_to_go > 0
      date += 1.day
      unless date.saturday? || date.sunday?
        days_to_go -= 1
      end
    end
    date
  end

end
