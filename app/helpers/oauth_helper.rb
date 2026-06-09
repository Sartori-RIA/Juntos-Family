module OauthHelper
  def google_oauth_enabled?
    ENV["GOOGLE_OAUTH_CLIENT_ID"].present? && ENV["GOOGLE_OAUTH_CLIENT_SECRET"].present?
  end

  def google_sign_in_button_class(variant: :default)
    {
      default: "inline-flex min-h-11 w-full items-center justify-center gap-3 rounded-xl border border-stone-300 bg-white px-4 py-3 text-sm font-medium text-stone-800 shadow-sm hover:bg-stone-50",
      compact: "inline-flex min-h-11 shrink-0 items-center justify-center gap-2 rounded-lg border border-stone-300 bg-white px-3 py-2 text-sm font-medium text-stone-800 shadow-sm hover:bg-stone-50",
      on_amber: "inline-flex min-h-12 w-full max-w-sm items-center justify-center gap-3 rounded-xl border border-white/80 bg-white px-6 py-3 text-base font-medium text-stone-800 shadow-sm hover:bg-amber-50"
    }.fetch(variant)
  end
end
