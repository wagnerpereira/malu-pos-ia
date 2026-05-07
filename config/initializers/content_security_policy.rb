Rails.application.configure do
  config.content_security_policy do |policy|
    policy.default_src :self
    policy.script_src  :self, :unsafe_inline, "https://www.google.com/jsapi", "https://www.gstatic.com"
    policy.style_src   :self, :unsafe_inline, "https://fonts.googleapis.com"
    policy.font_src    :self, :data, "https://fonts.gstatic.com"
    policy.img_src     :self, :data, :https
    policy.connect_src :self
    policy.object_src  :none
    policy.frame_ancestors :self
  end
  config.content_security_policy_report_only = false
end
