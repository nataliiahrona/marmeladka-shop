# frozen_string_literal: true

require_relative "boot"

require "rails/all"
require "ostruct"

Bundler.require(*Rails.groups)

module MarmeladkaShop
  class Application < Rails::Application
    config.load_defaults 8.1

    # якщо хочеш UI (views/layout) — false
    # якщо чисто API — true
    config.api_only = false
  end
end
