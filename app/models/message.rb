class Message < ApplicationRecord
  ROLES = %w[user assistant system].freeze
  INTENTS = %w[saudacao faq base_conhecimento financeiro comercial sac confirmacao despedida indefinido].freeze

  belongs_to :conversation
  belongs_to :sector, optional: true

  validates :role, inclusion: { in: ROLES }
  validates :content, presence: true

  scope :from_user, -> { where(role: "user") }
  scope :from_malu, -> { where(role: "assistant") }
end
