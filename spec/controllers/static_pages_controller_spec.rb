require 'rails_helper'

RSpec.describe StaticPagesController, type: :controller do
  # Verificar que la acción GET #home devuelva un status de éxito
  describe "GET #home" do
    it "returns http success" do
      get :home
      expect(response).to have_http_status(:success) # Verifica que la respuesta HTTP sea un 200
    end
  end

  # Verificar que la acción GET #help devuelva un status de éxito
  describe "GET #help" do
    it "returns http success" do
      get :help
      expect(response).to have_http_status(:success)
    end
  end

  # Verificar que la acción GET #about devuelva un status de éxito
  describe "GET #about" do
    it "returns http success" do
      get :about
      expect(response).to have_http_status(:success)
    end
  end
  describe "GET #contact" do
it "returns http success" do
get :contact
expect(response).to have_http_status(:success)
end
end
end

