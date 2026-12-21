# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Search results facets", type: :system, js: true do
  it "expands a collapsed facet when its heading is clicked" do
    VCR.use_cassette("record_view_search_navigation", match_requests_on: [:query], allow_playback_repeats: true) do
      visit root_path(q: "cat", search_field: "all_fields")

      facet = find(".facet-limit.blacklight-contributingInstitution_ssim")
      toggle = facet.find("button.accordion-button")

      expect(toggle["aria-expanded"]).to eq("false")
      expect(facet).to have_no_css(".facet-values", visible: :visible)

      toggle.click

      expect(facet).to have_css('button.accordion-button[aria-expanded="true"]')
      expect(facet).to have_css(".facet-values li", visible: :visible, minimum: 1)
    end
  end
end
