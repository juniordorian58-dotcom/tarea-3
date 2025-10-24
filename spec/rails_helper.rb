# spec/rails_helper.rb
require 'spec_helper'

ENV['RAILS_ENV'] ||= 'test'

# Requiere el entorno de Rails (esto carga toda la aplicación)
require File.expand_path('../config/environment', __dir__)

# Evita la ejecución de pruebas en el entorno de producción
abort("The Rails environment is running in production mode!") if Rails.env.production?

# Requiere las dependencias necesarias de RSpec y Capybara
require 'rspec/rails'
require 'capybara/rspec'  # Requiere Capybara para poder usar sus funcionalidades de DSL

# Puedes agregar otros requerimientos de archivos ruby en 'spec/support' si los necesitas.
# Dir[Rails.root.join('spec', 'support', '**', '*.rb')].each { |f| require f }

# Comprobación y ejecución de migraciones pendientes antes de correr las pruebas
begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  puts e.to_s.strip
  exit 1
end

# Configuración de RSpec
RSpec.configure do |config|
  # No estamos usando fixtures, asegúrate de que esta línea esté eliminada o comentada
  # config.fixture_path = "#{::Rails.root}/spec/fixtures"  # Ya no estamos usando fixtures

  # Si no usas ActiveRecord o prefieres no correr cada ejemplo dentro de una transacción, ponlo en false.
  # Si usas ActiveRecord y prefieres que cada prueba corra dentro de una transacción, ponlo en true.
  config.use_transactional_fixtures = false  # Aquí lo he dejado en false, pero si quieres usar transacciones, cámbialo a true

  # Configuración automática de RSpec para los diferentes tipos de pruebas
  config.infer_spec_type_from_file_location!

  # Filtra las líneas de las gemas de Rails en los backtraces para facilitar la depuración
  config.filter_rails_from_backtrace!

  # Si usas Capybara, asegúrate de que esta línea esté presente
  config.include Capybara::DSL

  # Configuración adicional opcional para otras gemas
  # config.include FactoryBot::Syntax::Methods  # Si usas FactoryBot, descomenta esta línea
end
