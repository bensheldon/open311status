# frozen_string_literal: true

# faraday_middleware 0.14 (pulled in by the open311 gem) calls
# `JSON.parse(body, options_hash)`. json 3.x only accepts keyword options,
# so that raises ArgumentError, which surfaces as Faraday::Error::ParsingError.
# Redefine the parser to pass the options as keywords.
require "faraday_middleware"

FaradayMiddleware::ParseJson.define_parser do |body, parser_options|
  JSON.parse(body, **(parser_options || {})) unless body.strip.empty?
end
