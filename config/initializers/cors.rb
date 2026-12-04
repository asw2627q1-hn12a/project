frontend_origins = ENV.fetch("FRONTEND_ORIGINS", Rails.env.development? ? "http://localhost:5173" : "")
frontend_origins = frontend_origins.split(",").map { |origin| origin.strip.sub(%r{/+\z}, "") }.reject(&:empty?).uniq

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins "https://editor.swagger.io", *frontend_origins

    resource "/api/*",
      headers: %w[X-API-Key Content-Type],
      methods: %i[get post patch put delete]
  end
end
