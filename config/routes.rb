Rails.application.routes.draw do
  # Define la ruta raíz como la acción home del controlador static_pages
  root "static_pages#home"

  # Define las otras rutas de la página estática
  get "static_pages/home"
  get "static_pages/help"
  get 'static_pages/about'
  get 'static_pages/contact'

  # Ruta para la comprobación de salud del servidor
  get "up" => "rails/health#show", as: :rails_health_check

  # Otras rutas relacionadas con PWA (opcional)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
