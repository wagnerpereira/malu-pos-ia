require "faraday"
require "faraday/retry"
require "json"

module OpenRouter
  class Client
    Error = Class.new(StandardError)
    NotConfiguredError = Class.new(Error)
    APIError = Class.new(Error)

    def initialize(config: Config)
      @config = config
    end

    def chat(messages:, model: nil, temperature: 0.3, max_tokens: 600, json_mode: false)
      raise NotConfiguredError, "OPENROUTER_API_KEY ausente" unless config.configured?

      payload = {
        model: model || config.model,
        messages: messages,
        temperature: temperature,
        max_tokens: max_tokens
      }
      payload[:response_format] = { type: "json_object" } if json_mode

      response = connection.post("chat/completions") do |req|
        req.body = payload.to_json
      end

      if response.success?
        parse(response.body)
      else
        raise APIError, "OpenRouter #{response.status}: #{response.body}"
      end
    rescue Faraday::Error => e
      raise APIError, "Erro de transporte OpenRouter: #{e.message}"
    end

    private

    attr_reader :config

    def parse(body)
      payload = JSON.parse(body)
      content = payload.dig("choices", 0, "message", "content").to_s.strip
      raise APIError, "Resposta vazia do modelo" if content.empty?
      content
    end

    def connection
      @connection ||= Faraday.new(url: config.base_url) do |f|
        f.request :retry, max: 2, interval: 0.4, backoff_factor: 2,
          exceptions: [ Faraday::TimeoutError, Faraday::ConnectionFailed ]
        f.headers["Authorization"] = "Bearer #{config.api_key}"
        f.headers["Content-Type"] = "application/json"
        f.headers["HTTP-Referer"] = config.app_referer
        f.headers["X-Title"] = config.app_title
        f.options.timeout = config.timeout
        f.adapter Faraday.default_adapter
      end
    end
  end
end
