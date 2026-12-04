# frozen_string_literal: true

require "rails_helper"

RSpec.describe FunnelCake::ShowSidebarComponent, type: :component do
  include ViewComponent::TestHelpers

  let(:document) { SolrDocument.new(id: "abc123", title_tsim: ["A Record"], preview_ssim: ["https://example.com/thumb.jpg"]) }
  let(:presenter) { instance_double(Blacklight::DocumentPresenter, document: document) }
  let(:more_like_this) { [] }

  before do
    allow(document).to receive(:more_like_this).and_return(more_like_this)
    with_controller_class(CatalogController) do
      render_inline(described_class.new(presenter: presenter))
    end
  end

  it "renders the preview thumbnail" do
    expect(page).to have_css(".show-thumbnail img[src='https://example.com/thumb.jpg'][alt='A Record']")
  end

  it "does not render the show tools" do
    expect(page).to have_no_css(".show-tools")
  end

  context "without more like this results" do
    it "does not render the More Like This card" do
      expect(page).to have_no_text("More Like This")
    end
  end

  context "with more like this results" do
    let(:more_like_this) { [SolrDocument.new(id: "related1", title_tsim: ["Related Record"])] }

    it "renders the More Like This card" do
      expect(page).to have_text("More Like This")
      expect(page).to have_css("li.more_like_this_document", count: 1)
    end
  end
end
