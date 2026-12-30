# frozen_string_literal: true

class Catppuccinifier
  WHITESPACE = " \t\r\n"

  def initialize(theme:)
    @color_provider = Themes::ColorProvider.new(theme:)
  end

  def catppuccinify(filepath:)
    File.foreach(filepath) do |line|
      print(colorize_line(line))
    end
  end

  private

  attr_reader :color_provider

  def colorize_line(line)
    colorized_characters = line.chars.map do |character|
      colorize_character(character)
    end

    colorized_characters.join
  end

  def colorize_character(character)
    return character if WHITESPACE.include?(character)

    hex_code = color_provider.random_color
    rgb_values = Utility::HexTranslator.hex_to_rgb_ansi_string(hex_code:)

    "\e[38;2;#{rgb_values}m#{character}\e[0m"
  end
end
