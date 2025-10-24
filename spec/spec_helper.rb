# spec/spec_helper.rb

# Requiere las configuraciones necesarias
require 'spec_helper'
ENV['RAILS_ENV'] ||= 'test'

# Carga el entorno de Rails
require File.expand_path('../config/environment', __dir__)

# Evita la ejecución de pruebas en el entorno de producción
abort("The Rails environment is running in production mode!") if Rails.env.production?

# Requiere las dependencias necesarias de RSpec y Capybara
require 'rspec/rails'
require 'capybara/rspec'  # Requiere Capybara para poder usar sus funcionalidades de DSL

# Requiere archivos adicionales si los necesitas. Puedes agregar archivos Ruby personalizados en 'spec/support' si es necesario.
# Dir[Rails.root.join('spec', 'support', '**', '*.rb')].each { |f| require f }

# Verifica si hay migraciones pendientes y las aplica antes de ejecutar las pruebas
begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  puts e.to_s.strip
  exit 1
end

RSpec.configure do |config|
  # Asegúrate de que esta línea esté comentada o eliminada si no usas fixtures con RSpec.
  # Si no usas fixtures, esta línea no es necesaria y puede causar conflictos con el uso de FactoryBot u otras soluciones.
  # config.fixture_path = "#{::Rails.root}/spec/fixtures"   # ¡Eliminada!

  # Si no usas ActiveRecord o prefieres no correr cada ejemplo dentro de una transacción, asigna `false`.
  config.use_transactional_fixtures = false  # Desactivado porque no estás usando transacciones para las pruebas.

  # Configuración automática de RSpec según el tipo de archivo de prueba (por ejemplo, para controladores, modelos, etc.).
  config.infer_spec_type_from_file_location!

  # Filtra las líneas de las gemas de Rails en los backtraces para facilitar la depuración.
  config.filter_rails_from_backtrace!

  # Si usas Capybara, asegúrate de que esta línea esté presente.
  config.include Capybara::DSL
end
