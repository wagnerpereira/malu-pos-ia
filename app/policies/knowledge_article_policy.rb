class KnowledgeArticlePolicy < ApplicationPolicy
  class Scope < Scope
    def resolve = scope.all
  end
end
