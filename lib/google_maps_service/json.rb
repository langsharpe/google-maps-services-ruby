require "multi_json"

module GoogleMapsService
  # JSON parsing and generation, delegated to the multi_json gem.
  #
  # multi_json 1.21 renamed its API and deprecated the old names: the
  # +MultiJson+ constant became +MultiJSON+, +load+ and +dump+ became +parse+
  # and +generate+, and the +symbolize_keys+ option became +symbolize_names+.
  # That release needs Ruby 3.2, so older Rubies still resolve to a multi_json
  # that only has the old names. This module calls whichever API the installed
  # multi_json provides.
  module Json
    def self.parse(string)
      if defined?(::MultiJSON)
        ::MultiJSON.parse(string, symbolize_names: true)
      else
        ::MultiJson.load(string, symbolize_keys: true)
      end
    end

    def self.generate(object)
      if defined?(::MultiJSON)
        ::MultiJSON.generate(object)
      else
        ::MultiJson.dump(object)
      end
    end
  end
end
