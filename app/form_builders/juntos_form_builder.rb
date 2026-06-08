class JuntosFormBuilder < ActionView::Helpers::FormBuilder
  INPUT_CLASSES = "block w-full rounded-lg border border-stone-300 px-3 py-2 text-stone-900 shadow-sm focus:border-amber-500 focus:outline-none focus:ring-2 focus:ring-amber-500/30".freeze
  LABEL_CLASSES = "mb-1 block text-sm font-medium text-stone-700".freeze

  def label(method, text = nil, options = {}, &block)
    super(method, text, options.merge(class: LABEL_CLASSES), &block)
  end

  def text_field(method, options = {})
    super(method, options.merge(class: input_class(options)))
  end

  def email_field(method, options = {})
    super(method, options.merge(class: input_class(options)))
  end

  def password_field(method, options = {})
    super(method, options.merge(class: input_class(options)))
  end

  def date_field(method, options = {})
    super(method, options.merge(class: input_class(options)))
  end

  def text_area(method, options = {})
    super(method, options.merge(class: input_class(options, "min-h-24")))
  end

  private

  def input_class(options, extra = nil)
    [ INPUT_CLASSES, extra, options[:class] ].compact.join(" ")
  end
end
