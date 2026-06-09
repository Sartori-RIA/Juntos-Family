module AdminHelper
  def admin_nav_link(path, label, current: false)
    classes = if current
                "rounded-lg bg-amber-100 px-3 py-1.5 text-sm font-medium text-amber-900"
              else
                "rounded-lg px-3 py-1.5 text-sm font-medium text-stone-600 hover:bg-stone-100"
              end

    link_to label, path, class: classes
  end
end
