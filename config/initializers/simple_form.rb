# frozen_string_literal: true

module SimpleFormJuntos
  INPUT = "block w-full rounded-xl border border-stone-300 px-3.5 py-2.5 text-stone-900 shadow-sm " \
          "focus:border-amber-500 focus:outline-none focus:ring-2 focus:ring-amber-500/30".freeze
  INPUT_ERROR = "border-red-300 focus:border-red-400 focus:ring-red-200/50".freeze
  LABEL = "block text-sm font-medium text-stone-700".freeze
  FILE = "block w-full text-sm text-stone-600 file:mr-3 file:rounded-lg file:border-0 " \
         "file:bg-amber-50 file:px-3 file:py-2 file:text-sm file:font-medium " \
         "file:text-amber-800 hover:file:bg-amber-100".freeze
  BTN_PRIMARY = "inline-flex min-h-11 cursor-pointer items-center justify-center rounded-xl " \
                "bg-amber-500 px-4 py-3 font-medium text-white hover:bg-amber-600".freeze
  BTN_FULL = "#{BTN_PRIMARY} w-full".freeze
  CHECKBOX = "rounded border-stone-300 text-amber-600 focus:ring-amber-500".freeze
end

SimpleForm.setup do |config|
  config.wrappers :juntos, class: "space-y-1" do |b|
    b.use :html5
    b.use :placeholder
    b.optional :maxlength
    b.optional :minlength
    b.optional :pattern
    b.optional :min_max
    b.optional :readonly
    b.use :label, class: SimpleFormJuntos::LABEL
    b.use :input, class: SimpleFormJuntos::INPUT, error_class: SimpleFormJuntos::INPUT_ERROR
    b.use :hint, wrap_with: { tag: :p, class: "mt-1 text-xs text-stone-500" }
    b.use :error, wrap_with: { tag: :p, class: "mt-1 text-sm text-red-600" }
  end

  config.wrappers :juntos_boolean, class: "flex items-center gap-2" do |b|
    b.use :html5
    b.optional :readonly
    b.use :input, class: SimpleFormJuntos::CHECKBOX
    b.use :label, class: "mb-0 text-sm font-normal text-stone-700"
    b.use :error, wrap_with: { tag: :p, class: "text-sm text-red-600" }
  end

  config.wrappers :juntos_radio, item_wrapper_class: "flex items-center gap-2 rounded-xl " \
    "border border-stone-200 px-4 py-3 hover:bg-stone-50", item_label_class: "text-sm text-stone-800" do |b|
    b.use :html5
    b.use :label_input
    b.use :error, wrap_with: { tag: :p, class: "mt-1 text-sm text-red-600" }
  end

  config.default_wrapper = :juntos
  config.wrapper_mappings = {
    boolean: :juntos_boolean,
    radio_buttons: :juntos_radio,
    check_boxes: :juntos_boolean
  }

  config.button_class = SimpleFormJuntos::BTN_PRIMARY
  config.default_form_class = "space-y-5"
  config.browser_validations = false
  config.error_notification_tag = :div
  config.error_notification_class = "hidden"
end
