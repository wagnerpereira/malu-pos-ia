class SectorPolicy < ApplicationPolicy
  def toggle_active? = user.present?

  class Scope < Scope
    def resolve = scope.all
  end
end
