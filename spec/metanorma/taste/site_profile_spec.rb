# frozen_string_literal: true

require_relative "../../spec_helper"
require "yaml"

module SiteProfileValidation
  PALETTE_KEYS = %w[
    primary accent accent_deep primary_light accent_light warm warm_light
    gradient
  ].freeze
  TYPOGRAPHY_KEYS = %w[font_body font_sans font_mono font_url].freeze
  SCALAR_CLASSES = [String, Integer, Float, TrueClass, FalseClass,
                    NilClass].freeze
  FORBIDDEN_CODE_KEYS = %w[
    scripts build_scripts renderer code hooks plugins
  ].freeze
  FORBIDDEN_ROOT_KEYS = %w[
    nav navigation menu toc order documents pages
  ].freeze

  EXPECTED_IDENTITY = {
    "schema_version" => 1,
    "id" => "pdfa",
    "outputs" => %w[site-spa site-static].freeze,
    "title" => "PDF Association Documents",
    "tagline" => "Specifications, application notes, technical notes and " \
                 "best practice guides for PDF technology",
    "description" => "PDF Association documents including specifications, " \
                     "application notes, technical notes and best practice " \
                     "guides for PDF technology.",
    "language" => "en",
    "direction" => "ltr",
  }.freeze

  EXPECTED_BRAND = {
    "name" => "PDF Association",
    "publisher" => "PDF Association Inc.",
    "url" => "https://pdfa.org/",
    "home_label" => "PDF Association",
    "logo" => "assets/pdfa-logo.svg",
    "logo_alt" => "PDF Association logo",
  }.freeze

  EXPECTED_LABELS = {
    "home" => "Home",
    "documents" => "Documents",
    "all_documents" => "All documents",
    "contents" => "Contents",
    "on_this_page" => "On this page",
    "previous" => "Previous",
    "next" => "Next",
    "search" => "Search",
    "no_results" => "No results found",
    "skip_to_content" => "Skip to content",
    "not_found" => "Page not found",
  }.freeze

  EXPECTED_ROUTES = {
    "start_route" => "index.html",
    "index_file" => "index.html",
    "html_extension" => "html",
    "trailing_slash" => false,
  }.freeze

  EXPECTED_METADATA = {
    "site_name" => "PDF Association Documents",
    "locale" => "en",
    "publisher" => "PDF Association Inc.",
    "keywords" => [
      "PDF", "PDF Association", "specification", "application note",
      "technical note", "best practice guide"
    ].freeze,
    "color_scheme" => "light",
    "image" => "assets/pdfa-logo.svg",
    "image_alt" => "PDF Association logo",
    "open_graph_type" => "website",
    "twitter_card" => "summary",
  }.freeze

  EXPECTED_SEARCH = {
    "enabled" => true,
    "placeholder" => "Search documents",
    "shortcut" => "/",
    "minimum_query_length" => 2,
    "no_results" => "No results found",
  }.freeze

  EXPECTED_THEME = {
    "name" => "pdfa",
    "profile" => "theme.yaml",
    "stylesheet" => "htmlstylesheet-override.css",
    "stylesheet_source" => "htmlstylesheet-override.scss",
    "default_mode" => "light",
    "modes" => %w[light sepia dark oled].freeze,
  }.freeze

  EXPECTED_ACCESSIBILITY = {
    "standard" => "WCAG 2.2 AA",
    "skip_link" => true,
    "landmarks" => true,
    "focus_visible" => true,
    "reduced_motion" => true,
    "minimum_contrast_ratio" => 4.5,
  }.freeze

  module_function

  def unknown_keys(yaml, model_class, path = "$")
    return ["#{path}: expected a mapping"] unless yaml.is_a?(Hash)

    allowed = model_class.attributes.keys.map(&:to_s)
    (yaml.keys - allowed).map { |key| "#{path}.#{key}" } +
      yaml.flat_map do |key, value|
        attribute = model_class.attributes[key.to_sym]
        nested_unknown_keys(value, attribute, "#{path}.#{key}")
      end
  end

  def nested_unknown_keys(value, attribute, path)
    type = attribute&.type
    return [] unless serializable_type?(type)

    items = attribute.collection? ? Array(value) : [value]
    items.each_with_index.flat_map do |item, index|
      unknown_keys(item, type, nested_path(attribute, path, index))
    end
  end

  def serializable_type?(type)
    type.is_a?(Class) && type < Lutaml::Model::Serializable
  end

  def nested_path(attribute, path, index)
    attribute.collection? ? "#{path}[#{index}]" : path
  end

  def leaf_values(value)
    case value
    when Hash then value.values.flat_map { |item| leaf_values(item) }
    when Array then value.flat_map { |item| leaf_values(item) }
    else [value]
    end
  end

  def scalar?(value)
    SCALAR_CLASSES.any? { |klass| value.is_a?(klass) }
  end

  def plain_scalars?(value)
    leaf_values(value).all? { |item| scalar?(item) }
  end

  def all_keys(value)
    case value
    when Hash then value.keys + value.values.flat_map { |item| all_keys(item) }
    when Array then value.flat_map { |item| all_keys(item) }
    else []
    end
  end

  def all_arrays(value)
    case value
    when Hash then value.values.flat_map { |item| all_arrays(item) }
    when Array then [value] + value.flat_map { |item| all_arrays(item) }
    else []
    end
  end

  def all_hashes(value)
    case value
    when Hash then [value] + value.values.flat_map { |item| all_hashes(item) }
    when Array then value.flat_map { |item| all_hashes(item) }
    else []
    end
  end

  def list_values_are_strings?(value)
    all_arrays(value).all? { |list| list.all?(String) }
  end

  def has_href?(value)
    all_hashes(value).any? { |hash| hash.key?("href") }
  end

  def identity_values(profile)
    {
      "schema_version" => profile.schema_version,
      "id" => profile.id,
      "outputs" => profile.outputs,
      "title" => profile.title,
      "tagline" => profile.tagline,
      "description" => profile.description,
      "language" => profile.language,
      "direction" => profile.direction,
    }
  end

  def brand_values(profile)
    brand = profile.brand
    {
      "name" => brand.name,
      "publisher" => brand.publisher,
      "url" => brand.url,
      "home_label" => brand.home_label,
      "logo" => brand.logo.file,
      "logo_alt" => brand.logo.alt,
    }
  end

  def palette_values(palette)
    {
      "primary" => palette.primary,
      "accent" => palette.accent,
      "accent_deep" => palette.accent_deep,
      "primary_light" => palette.primary_light,
      "accent_light" => palette.accent_light,
      "warm" => palette.warm,
      "warm_light" => palette.warm_light,
      "gradient" => palette.gradient,
    }
  end

  def typography_values(typography)
    {
      "font_body" => typography.font_body,
      "font_sans" => typography.font_sans,
      "font_mono" => typography.font_mono,
      "font_url" => typography.font_url,
    }
  end

  def labels_values(profile)
    labels = profile.labels
    {
      "home" => labels.home,
      "documents" => labels.documents,
      "all_documents" => labels.all_documents,
      "contents" => labels.contents,
      "on_this_page" => labels.on_this_page,
      "previous" => labels.previous,
      "next" => labels.next,
      "search" => labels.search,
      "no_results" => labels.no_results,
      "skip_to_content" => labels.skip_to_content,
      "not_found" => labels.not_found,
    }
  end

  def route_values(profile)
    routes = profile.route_defaults
    {
      "start_route" => routes.start_route,
      "index_file" => routes.index_file,
      "html_extension" => routes.html_extension,
      "trailing_slash" => routes.trailing_slash,
    }
  end

  def metadata_values(profile)
    metadata = profile.metadata
    social = metadata.social
    {
      "site_name" => metadata.site_name,
      "locale" => metadata.locale,
      "publisher" => metadata.publisher,
      "keywords" => metadata.keywords,
      "color_scheme" => metadata.color_scheme,
      "image" => social.image,
      "image_alt" => social.image_alt,
      "open_graph_type" => social.open_graph_type,
      "twitter_card" => social.twitter_card,
    }
  end

  def search_values(profile)
    search = profile.search
    {
      "enabled" => search.enabled,
      "placeholder" => search.placeholder,
      "shortcut" => search.shortcut,
      "minimum_query_length" => search.minimum_query_length,
      "no_results" => search.no_results,
    }
  end

  def theme_values(profile)
    theme = profile.theme
    {
      "name" => theme.name,
      "profile" => theme.profile,
      "stylesheet" => theme.stylesheet,
      "stylesheet_source" => theme.stylesheet_source,
      "default_mode" => theme.default_mode,
      "modes" => theme.modes,
    }
  end

  def accessibility_values(profile)
    access = profile.accessibility
    {
      "standard" => access.standard,
      "skip_link" => access.skip_link,
      "landmarks" => access.landmarks,
      "focus_visible" => access.focus_visible,
      "reduced_motion" => access.reduced_motion,
      "minimum_contrast_ratio" => access.minimum_contrast_ratio,
    }
  end

  def references(profile)
    brand_references(profile)
      .merge(profile_references(profile))
      .merge(component_references(profile))
  end

  def brand_references(profile)
    brand = profile.brand
    theme = profile.theme
    social = profile.metadata.social
    {
      "brand.logo.file" => brand.logo.file,
      "metadata.social.image" => social.image,
      "theme.profile" => theme.profile,
      "theme.stylesheet" => theme.stylesheet,
      "theme.stylesheet_source" => theme.stylesheet_source,
    }
  end

  def profile_references(profile)
    refs = profile.profiles
    {
      "profiles.config" => refs.config,
      "profiles.theme" => refs.theme,
      "profiles.labels" => refs.labels,
      "profiles.label_style" => refs.label_style,
      "profiles.pdf_stylesheet" => refs.pdf_stylesheet,
      "profiles.relaton_render" => refs.relaton_render,
      "profiles.stylesheet" => refs.stylesheet,
      "profiles.stylesheet_source" => refs.stylesheet_source,
      "profiles.copyright" => refs.copyright,
    }
  end

  def component_references(profile)
    pages = profile.page_profiles
    components = profile.component_profiles
    {
      "page_profiles.document" => pages.document,
      "page_profiles.home" => pages.home,
      "component_profiles.cover" => components.cover,
      "component_profiles.intro" => components.intro,
      "component_profiles.header" => components.header,
      "component_profiles.footer" => components.footer,
    }
  end

  def missing_references(profile, data_dir)
    references(profile).filter_map do |label, reference|
      reference_problem(label, reference, data_dir)
    end
  end

  def reference_problem(label, reference, data_dir)
    return "#{label} is not a string" unless reference.is_a?(String)
    return "#{label} is not relative: #{reference}" if absolute?(reference)

    resolved = File.expand_path(reference, data_dir)
    "#{label} is missing: #{reference}" unless File.file?(resolved)
  end

  def absolute?(reference)
    reference.start_with?("/", "http://", "https://")
  end
end

RSpec.describe Metanorma::Taste::SiteProfile do
  let(:data_dir) { File.expand_path("../../../data/pdfa", __dir__) }
  let(:profile_path) { File.join(data_dir, "site.yaml") }
  let(:raw) { YAML.safe_load_file(profile_path, aliases: false) }
  let(:profile) { described_class.from_file(profile_path) }
  let(:theme) do
    YAML.safe_load_file(File.join(data_dir, "theme.yaml"), aliases: false)
  end

  it "parses as plain YAML data with safe_load and no aliases" do
    expect(SiteProfileValidation.plain_scalars?(raw)).to be(true)
  end

  it "is data only: no code markers, templates or scripts" do
    content = File.read(profile_path, encoding: "UTF-8")
    expect(content).not_to include("!ruby/", "<%", "{{", "{%")
  end

  it "declares no script, hook, renderer or plugin keys" do
    keys = SiteProfileValidation.all_keys(raw)
    expect(keys & SiteProfileValidation::FORBIDDEN_CODE_KEYS).to be_empty
  end

  it "declares only keys the typed SiteProfile model knows" do
    unknown = SiteProfileValidation.unknown_keys(raw, described_class)
    expect(unknown).to be_empty
  end

  it "declares the profile identity and target site outputs" do
    expect(SiteProfileValidation.identity_values(profile))
      .to eq(SiteProfileValidation::EXPECTED_IDENTITY)
  end

  it "carries the PDFA brand, logo and logo alt text" do
    expect(SiteProfileValidation.brand_values(profile))
      .to eq(SiteProfileValidation::EXPECTED_BRAND)
  end

  it "mirrors the PDFA theme palette values" do
    expect(SiteProfileValidation.palette_values(profile.palette))
      .to eq(theme.slice(*SiteProfileValidation::PALETTE_KEYS))
  end

  it "mirrors the PDFA theme typography values" do
    expect(SiteProfileValidation.typography_values(profile.typography))
      .to eq(theme.slice(*SiteProfileValidation::TYPOGRAPHY_KEYS))
  end

  it "carries the site labels without any navigation structure" do
    expect(SiteProfileValidation.labels_values(profile))
      .to eq(SiteProfileValidation::EXPECTED_LABELS)
  end

  it "carries route and start-route defaults" do
    expect(SiteProfileValidation.route_values(profile))
      .to eq(SiteProfileValidation::EXPECTED_ROUTES)
  end

  it "carries metadata and social defaults" do
    expect(SiteProfileValidation.metadata_values(profile))
      .to eq(SiteProfileValidation::EXPECTED_METADATA)
  end

  it "carries search settings" do
    expect(SiteProfileValidation.search_values(profile))
      .to eq(SiteProfileValidation::EXPECTED_SEARCH)
  end

  it "carries theme settings" do
    expect(SiteProfileValidation.theme_values(profile))
      .to eq(SiteProfileValidation::EXPECTED_THEME)
  end

  it "carries accessibility settings" do
    expect(SiteProfileValidation.accessibility_values(profile))
      .to eq(SiteProfileValidation::EXPECTED_ACCESSIBILITY)
  end

  it "declares no navigation, menu or document-order root keys" do
    keys = raw.keys & SiteProfileValidation::FORBIDDEN_ROOT_KEYS
    expect(keys).to be_empty
  end

  it "lists only string values, never link or order records" do
    expect(SiteProfileValidation.list_values_are_strings?(raw)).to be(true)
  end

  it "carries no link records" do
    expect(SiteProfileValidation.has_href?(raw)).to be(false)
  end

  it "declares profile and asset references" do
    expect(SiteProfileValidation.references(profile)).not_to be_empty
  end

  it "resolves every profile and asset reference to an existing file" do
    missing = SiteProfileValidation.missing_references(profile, data_dir)
    expect(missing).to be_empty
  end

  it "reuses the PDFA logo asset rather than duplicating it" do
    expect(profile.metadata.social.image).to eq(profile.brand.logo.file)
  end

  it "records the profile file directory as its source directory" do
    expect(profile.source_dir).to eq(data_dir)
  end

  it "resolves a relative profile reference against the source directory" do
    expect(profile.resolve_reference(profile.brand.logo.file))
      .to eq(File.join(data_dir, "assets", "pdfa-logo.svg"))
  end

  describe "profile loading" do
    it "loads the typed profile through the taste register" do
      loaded = Metanorma::TasteRegister.site_profile(:pdfa)
      expect(loaded).to be_a(described_class)
    end

    it "loads the PDFA profile content through the register" do
      loaded = Metanorma::TasteRegister.site_profile(:pdfa)
      expect([loaded.id, loaded.brand.name, loaded.source_dir])
        .to eq(["pdfa", "PDF Association", data_dir])
    end

    it "returns nil for a taste without a site profile" do
      expect(Metanorma::TasteRegister.site_profile(:icc)).to be_nil
    end
  end
end
