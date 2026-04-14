module ApplicationHelper
  # Official-style type colors (matches modern Pokémon games / Pokémon HOME palette; keys = PokeAPI lowercase names).
  POKEMON_TYPE_HEX_COLORS = {
    "normal" => "#9099A1",
    "fighting" => "#CE4069",
    "flying" => "#8FA8DD",
    "poison" => "#AB6AC8",
    "ground" => "#D97746",
    "rock" => "#C4B78B",
    "bug" => "#90C12C",
    "ghost" => "#5269AC",
    "steel" => "#5A8EA1",
    "fire" => "#FF9C54",
    "water" => "#4D90D5",
    "grass" => "#63BB5B",
    "electric" => "#F3D23B",
    "psychic" => "#FA7179",
    "ice" => "#74CEC0",
    "dragon" => "#0A6DC4",
    "dark" => "#5A5466",
    "fairy" => "#EC8FE6",
    "stellar" => "#44C8B8"
  }.freeze

  # Inline styles for a type badge: background from hash + contrasting text.
  def pokemon_type_badge_style(type)
    hex = POKEMON_TYPE_HEX_COLORS[type.name.to_s.downcase] || "#6c757d"
    fg = readable_text_color_for_hex_background(hex)
    "background-color: #{hex}; color: #{fg};"
  end

  def readable_text_color_for_hex_background(hex)
    h = hex.to_s.delete("#")
    return "#ffffff" unless h.length == 6

    r, g, b = h.scan(/../).map(&:hex)
    luma = (0.299 * r + 0.587 * g + 0.114 * b) / 255.0
    luma > 0.55 ? "#1a1a1a" : "#ffffff"
  end
end
