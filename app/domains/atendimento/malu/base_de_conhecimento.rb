module Atendimento
  module Malu
    class BaseDeConhecimento
      def to_prompt
        sections = []
        sections << "PERGUNTAS FREQUENTES:\n#{faqs}" if FaqEntry.published.exists?
        sections << "BASE DE CONHECIMENTO:\n#{articles}" if KnowledgeArticle.published.exists?
        sections << "SETORES DISPONÍVEIS:\n#{sectors}" if Sector.active.exists?
        sections.join("\n\n---\n\n")
      end

      private

      def faqs
        FaqEntry.published.ordered.map do |faq|
          "[#{faq.category}] #{faq.question}\n#{faq.answer}"
        end.join("\n\n")
      end

      def articles
        KnowledgeArticle.published.ordered.map do |article|
          "[#{article.category}] #{article.title}\n#{article.summary || article.content.truncate(400)}"
        end.join("\n\n")
      end

      def sectors
        Sector.active.ordered.map do |s|
          "- #{s.name} (#{s.slug}): #{s.description}. Contato: #{s.contact_email} / #{s.contact_phone}. Atendimento: #{s.business_hours}. Palavras-chave: #{s.keyword_list.join(", ")}."
        end.join("\n")
      end
    end
  end
end
