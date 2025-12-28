module ApplicationHelper
  def format_uah(cents)
    format("%.2f ₴", cents.to_i / 100.0)
  end

  # Робимо URL безпечним:
  # - порожній -> nil
  # - //example.com -> https://example.com
  # - http://... -> https://... (щоб не було mixed content)

  def normalize_image_url(url)
    u = url.to_s.strip
    return nil if u.blank?

    u = "https:#{u}" if u.start_with?("//")
    u = u.sub(/\Ahttp:\/\//, "https://")
    u
  end

  def cart_count
    (session[:cart] || {}).values.map(&:to_i).sum
  end
  # Красивий плейсхолдер якщо немає картинки / або не завантажилась
  def image_placeholder(height: "h-44")
    content_tag(:div, "", class: "#{height} w-full rounded-2xl bg-gradient-to-br from-slate-100 to-slate-200")
  end
end
