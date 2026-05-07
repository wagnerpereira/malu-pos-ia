class Sector < ApplicationRecord
  SLUGS = %w[comercial financeiro sac].freeze

  has_many :conversations, dependent: :nullify
  has_many :messages, dependent: :nullify

  validates :name, :slug, presence: true, uniqueness: true
  validates :slug, inclusion: { in: SLUGS }

  scope :active, -> { where(active: true) }
  scope :ordered, -> { order(:name) }

  def keyword_list
    keywords.to_s.split(",").map(&:strip).reject(&:blank?)
  end
end
