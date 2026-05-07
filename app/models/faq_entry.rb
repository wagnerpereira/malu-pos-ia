class FaqEntry < ApplicationRecord
  CATEGORIES = %w[Atendimento Planos Carencias Financeiro Beneficios].freeze

  validates :question, :answer, :category, presence: true
  validates :category, inclusion: { in: CATEGORIES }

  scope :published, -> { where(published: true) }
  scope :ordered, -> { order(:position, :id) }
  scope :by_category, ->(category) { where(category: category) if category.present? }
  scope :search, ->(term) {
    next if term.blank?
    pattern = "%#{term.downcase}%"
    where("LOWER(question) LIKE :p OR LOWER(answer) LIKE :p", p: pattern)
  }
end
