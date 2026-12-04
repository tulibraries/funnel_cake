# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Catalog advanced search", type: :request do
  it "returns 404 for /catalog/advanced" do
    get "/catalog/advanced"

    expect(response).to have_http_status(:not_found)
  end
end
