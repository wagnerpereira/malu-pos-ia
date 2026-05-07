class Conversation < ApplicationRecord
  RESOLUTIONS = {
    "faq" => "Resolvido pelo FAQ",
    "knowledge" => "Resolvido pela base de conhecimento",
    "redirected" => "Encaminhado para atendimento",
    "abandoned" => "Sem resolução"
  }.freeze

  belongs_to :sector, optional: true
  has_many :messages, -> { order(:created_at) }, dependent: :destroy

  validates :session_token, presence: true, uniqueness: true
  validates :started_at, presence: true

  before_validation :assign_defaults

  scope :recent, -> { order(started_at: :desc) }
  scope :resolved_by_faq, -> { where(resolution: "faq") }
  scope :resolved_by_knowledge, -> { where(resolution: "knowledge") }
  scope :redirected, -> { where(resolution: "redirected") }
  scope :resolved, -> { where(resolution: %w[faq knowledge]) }

  def resolution_label
    RESOLUTIONS.fetch(resolution.to_s, "Em andamento")
  end

  def status
    return :ongoing if ended_at.blank?
    case resolution
    when "faq", "knowledge" then :resolved
    when "redirected" then :redirected
    else :closed
    end
  end

  def add_message!(role:, content:, intent: nil, sector: nil)
    messages.create!(role: role, content: content, intent: intent, sector: sector)
  end

  def close!(resolution:, sector: nil, satisfied: nil)
    update!(
      resolution: resolution,
      sector: sector || self.sector,
      ended_at: Time.current,
      user_satisfied: satisfied
    )
  end

  private

  def assign_defaults
    self.session_token ||= SecureRandom.hex(16)
    self.started_at ||= Time.current
  end
end
