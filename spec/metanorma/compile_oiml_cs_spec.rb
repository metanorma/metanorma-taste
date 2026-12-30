# frozen_string_literal: true

require "spec_helper"
require "metanorma"
require "json"
require "tmpdir"

RSpec.describe Metanorma::Compile do
  it "compiles OIML-CS procedures with ISO warnings", :aggregate_failures do
    Dir.mktmpdir do |dir|
      expect { compile_procedure(dir) }.not_to raise_error
      expect(warning_ids(dir)).to include("ISO_30", "ISO_127", "ISO_132",
                                          "ISO_139")
    end
  end

  def compile_procedure(dir)
    path = File.join(dir, "document.adoc")
    File.write(path, procedure)
    described_class.new.compile(path, type: "oiml-cs", extension_keys: [:xml],
                                      agree_to_terms: true)
  end

  def warning_ids(dir)
    report = JSON.parse(File.read(File.join(dir, "document.diagnostics.json")))
    report.fetch("diagnostics").filter_map do |entry|
      entry["rule_id"] if entry["policy"] == "warning"
    end
  end

  def procedure
    <<~ADOC
      = Appeals
      :docidentifier: OIML-CS PD-01
      :doctype: procedural-document
      :title-main-en: Appeals
      :language: en
      :docstage: 60
      :docsubstage: 60
      :mn-document-class: oiml-cs
      :mn-output-extensions: xml
      :local-cache-only:

      .Foreword

      The Management Committee prepared this document.

      == Scope

      This document covers appeals and/or complaints.

      == Appeals

      An appeal includes:

      . the decision
      . the reasons for the appeal.

      NOTE: The Board may ask for clarification.

      [bibliography]
      == References

      * [[[rules,local-rules]]], Appeals procedure
    ADOC
  end
end
