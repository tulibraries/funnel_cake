# frozen_string_literal: true

require "rails_helper"

RSpec.describe CatalogController do
  describe "search field configuration" do
    it "includes Collection Name as a searchable field" do
      search_field = described_class.blacklight_config.search_fields["collection"]

      expect(search_field).to be_present
      expect(search_field.label).to eq("Collection Name")
    end

    it "uses the collection Solr query fields" do
      search_field = described_class.blacklight_config.search_fields["collection"]

      expect(search_field.solr_parameters).to include(
        qf: "${collection_qf}",
        pf: "${collection_pf}"
      )
    end
  end

  describe "advanced search" do
    it "is disabled" do
      expect(described_class.blacklight_config.advanced_search.enabled).to be(false)
    end
  end

  describe "multi-valued field display" do
    let(:config) { described_class.blacklight_config }

    def joined?(field)
      field.join || field.separator_options.present?
    end

    it "joins every index field" do
      config.index_fields.each_value do |field|
        expect(joined?(field)).to be_truthy, "#{field.key} is not joined"
      end
    end

    it "joins every show field that is not rendered by a helper method" do
      config.show_fields.each_value.reject(&:helper_method).each do |field|
        expect(joined?(field)).to be_truthy, "#{field.key} is not joined"
      end
    end
  end
end
