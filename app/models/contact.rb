class Contact < ApplicationRecord
  belongs_to :organization
  has_many :portfolios

  def best_performance
    portfolios.maximum(:performance) || 0
  end

  def worst_performance
    portfolios.minimum(:performance) || 0
  end
end
