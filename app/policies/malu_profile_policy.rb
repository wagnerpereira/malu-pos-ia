class MaluProfilePolicy < ApplicationPolicy
  def edit? = user.present?
  def update? = user.present?
  def restore_default? = user.present?
end
