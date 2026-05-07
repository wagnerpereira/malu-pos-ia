Rack::Attack.enabled = false unless Rails.env.production? && ENV["ENABLE_RACK_ATTACK"] == "1"

class Rack::Attack
  throttle("logins/ip", limit: 10, period: 1.minute) do |req|
    req.ip if req.path.start_with?("/admin/entrar", "/admin/magic-link") && req.post?
  end

  throttle("chat/ip", limit: 30, period: 1.minute) do |req|
    req.ip if req.path == "/chat" && req.post?
  end

  self.throttled_responder = lambda do |_request|
    [ 429, { "Content-Type" => "application/json" },
     [ { error: "rate_limited", retry_after: 60 }.to_json ] ]
  end
end
