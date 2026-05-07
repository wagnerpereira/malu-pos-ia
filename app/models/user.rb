class User < ApplicationRecord
  devise :magic_link_authenticatable, :trackable, :timeoutable

  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :name, presence: true

  before_save :downcase_email

  def display_name
    name.presence || email
  end

  private

  def downcase_email
    self.email = email.to_s.downcase.strip
  end
end
