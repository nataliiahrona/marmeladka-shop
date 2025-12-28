# frozen_string_literal: true

# --- Хелпери ---

# Метод для конвертації гривень у копійки (бо в базі price_cents)
def price(hryvnias)
  (hryvnias * 100).to_i
end

puts "🌱 Починаємо наповнення бази..."

# --- 1. Створюємо категорії ---
categories_data = [
  { name: "Мармелад",   slug: "marmelad" },
  { name: "Шоколад",    slug: "chocolate" },
  { name: "Печиво",     slug: "cookies" },
  { name: "Зефір",      slug: "marshmallow" },
  { name: "Карамель",   slug: "caramel" },
  { name: "Десерти",    slug: "desserts" },
  { name: "Макаруни",   slug: "macarons" },
  { name: "Трюфелі",    slug: "truffles" },
]

categories_data.each do |c|
  Category.find_or_create_by!(slug: c[:slug]) do |cat|
    cat.name = c[:name]
  end
end

puts "✅ Категорії створено/оновлено"

# --- 2. Дані продуктів (Масив) ---
# Структура: [Назва, Slug категорії, Slug товару, Ціна(грн), Залишок, Featured?, Картинка, Опис]
products_list = [
  # --- Мармелад ---
  [
    "Мармеладні ведмедики", "marmelad", "gummy-bears", 129, 80, true,
    "https://images.unsplash.com/photo-1582058091505-f87a2e55a91f?auto=format&fit=crop&w=800&q=80",
    "Класичні різнокольорові мармеладні ведмедики."
  ],
  [
    "Желейні цукерки асорті", "marmelad", "jelly-mix", 119, 60, false,
    "https://images.unsplash.com/photo-1581798459219-318e76aecc7b?auto=format&fit=crop&w=800&q=80",
    "Яскравий мікс желейних цукерок різних форм."
  ],
  [
    "Кислі мармеладки", "marmelad", "sour-jellies", 139, 55, false,
    "https://images.unsplash.com/photo-1499195333224-3ce974eecb47?auto=format&fit=crop&w=800&q=80",
    "Кисло-солодкі мармеладні черв'ячки."
  ],

  # --- Шоколад ---
  [
    "Шоколадна плитка класична", "chocolate", "choco-bar-classic", 99, 120, true,
    "https://images.unsplash.com/photo-1511381978829-2c1a7e93b595?auto=format&fit=crop&w=800&q=80",
    "Класичний темний шоколад з високим вмістом какао."
  ],
  [
    "Шоколад з горіхами", "chocolate", "choco-nuts", 119, 90, false,
    "https://images.unsplash.com/photo-1548907040-4b223f5b706c?auto=format&fit=crop&w=800&q=80",
    "Молочна шоколадна плитка з цільними лісовими горіхами."
  ],

  # --- Печиво ---
  [
    "Печиво з шоколадною крихтою", "cookies", "chocochip-cookies", 99, 100, true,
    "https://images.unsplash.com/photo-1499636138143-bd649043ea52?auto=format&fit=crop&w=800&q=80",
    "Хрустке печиво з великими шматочками шоколаду."
  ],
  [
    "Вівсяне печиво", "cookies", "oat-cookies", 79, 120, false,
    "https://images.unsplash.com/photo-1618923850107-d1a234d7a73a?auto=format&fit=crop&w=800&q=80",
    "Корисне та поживне вівсяне печиво."
  ],

  # --- Зефір ---
  [
    "Маршмелоу класичні", "marshmallow", "marshmallows", 109, 110, true,
    "https://images.unsplash.com/photo-1533236592233-0c7f0fd86a7d?auto=format&fit=crop&w=800&q=80",
    "Білосніжні, ніжні маршмелоу до какао."
  ],

  # --- Карамель ---
  [
    "Карамель на паличці", "caramel", "caramel-lollipops", 59, 150, true,
    "https://images.unsplash.com/photo-1575224300306-1b8da36134ec?auto=format&fit=crop&w=800&q=80",
    "Класична кручена карамель на паличці."
  ],
  [
    "Тоффі (іриски)", "caramel", "toffee", 109, 100, false,
    "https://images.unsplash.com/photo-1614088685112-0a760b7163c8?auto=format&fit=crop&w=800&q=80",
    "Тягучі вершкові іриски."
  ],

  # --- Десерти ---
  [
    "Чізкейк (шматок)", "desserts", "cheesecake-slice", 149, 30, true,
    "https://images.unsplash.com/photo-1524351199678-c41985b047bf?auto=format&fit=crop&w=800&q=80",
    "Ніжний чізкейк Нью-Йорк."
  ],
  [
    "Брауні шоколадний", "desserts", "brownie", 109, 40, false,
    "https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=800&q=80",
    "Вологий, супер-шоколадний брауні."
  ],

  # --- Макаруни ---
  [
    "Макаруни асорті", "macarons", "macarons-mix", 199, 35, true,
    "https://images.unsplash.com/photo-1569864358642-9d1684040f43?auto=format&fit=crop&w=800&q=80",
    "Французькі макаруни з ніжною начинкою."
  ],

  # --- Трюфелі ---
  [
    "Шоколадні трюфелі", "truffles", "choco-truffles", 219, 40, true,
    "https://images.unsplash.com/photo-1605698802093-380980264a6d?auto=format&fit=crop&w=800&q=80",
    "Елітні трюфелі, посипані какао."
  ]
]

# --- 3. Наповнення продуктів ---

products_list.each do |name, cat_slug, slug, price_uah, stock, featured, img_url, desc|
  # 1. Знаходимо категорію (вона обов'язково має бути створена вище)
  category = Category.find_by!(slug: cat_slug)

  # 2. Створюємо або оновлюємо продукт
  # Використовуємо slug як унікальний ідентифікатор, щоб не дублювати товари при повторному запуску
  Product.find_or_create_by!(slug: slug) do |p|
    p.category    = category       # Прив'язка до категорії (belongs_to)
    p.name        = name
    p.price_cents = price(price_uah)
    p.stock       = stock
    p.featured    = featured
    p.description = desc
    p.image_url   = img_url
  end
end

puts "✅ Готово! Всього категорій: #{Category.count}, Товарів: #{Product.count}"