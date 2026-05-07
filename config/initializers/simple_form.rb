SimpleForm.setup do |config|
  config.wrappers :default, class: :form_group,
    hint_class: :field_with_hint, error_class: :field_with_errors, valid_class: :field_without_errors do |b|
    b.use :html5
    b.use :placeholder
    b.optional :maxlength
    b.optional :minlength
    b.optional :pattern
    b.optional :min_max
    b.optional :readonly
    b.use :label, class: :form_label
    b.use :input, class: :form_control, error_class: :is_invalid, valid_class: :is_valid
    b.use :full_error, wrap_with: { tag: :small, class: "error_explanation" }
    b.use :hint, wrap_with: { tag: :small, class: "form-hint" }
  end

  config.default_wrapper = :default
  config.boolean_style = :inline
  config.button_class = "btn btn-primary"
  config.error_notification_class = "error_explanation"
  config.label_text = lambda { |label, _required, _explicit| label }
  config.browser_validations = false
end
