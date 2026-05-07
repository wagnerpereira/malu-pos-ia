class KnowledgeArticle < ApplicationRecord
  CATEGORIES = [ "Planos", "Normas e Carências", "Atendimento", "Benefícios", "Procedimentos" ].freeze

  before_validation :assign_slug

  validates :title, :content, :category, :slug, presence: true
  validates :slug, uniqueness: true
  validates :category, inclusion: { in: CATEGORIES }

  scope :published, -> { where(published: true) }
  scope :ordered, -> { order(updated_at: :desc) }
  scope :by_category, ->(category) { where(category: category) if category.present? }
  scope :search, ->(term) {
    next if term.blank?
    pattern = "%#{term.downcase}%"
    where("LOWER(title) LIKE :p OR LOWER(content) LIKE :p OR LOWER(summary) LIKE :p", p: pattern)
  }

  def tag_list
    tags.to_s.split(",").map(&:strip).reject(&:blank?)
  end

  def tag_list=(value)
    self.tags = Array(value).map(&:strip).reject(&:blank?).join(", ")
  end

  private

  def assign_slug
    return if slug.present?
    self.slug = title.to_s.parameterize.first(80).presence || SecureRandom.hex(4)
  end
end
