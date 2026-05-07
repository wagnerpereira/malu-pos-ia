module OpenRouter
  module Config
    extend self

    DEFAULT_MODEL = "openai/gpt-4o-mini"
    DEFAULT_TIMEOUT = 30

    def api_key
      ENV["OPENROUTER_API_KEY"].presence
    end

    def base_url
      ENV.fetch("OPENROUTER_BASE_URL", "https://openrouter.ai/api/v1")
    end

    def model
      ENV.fetch("OPENROUTER_MODEL", DEFAULT_MODEL)
    end

    def timeout
      ENV.fetch("OPENROUTER_TIMEOUT", DEFAULT_TIMEOUT).to_i
    end

    def app_referer
      ENV.fetch("OPENROUTER_REFERER", "https://malu.fly.dev")
    end

    def app_title
      ENV.fetch("OPENROUTER_TITLE", "Malu - Ficticiodonto")
    end

    def configured?
      api_key.present?
    end
  end
end
