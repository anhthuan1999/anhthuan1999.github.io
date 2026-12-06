 module Jekyll
  module HideCustomBibtex
    # Drop internal fields (listed in `filtered_bibtex_keywords`) from the shown BibTeX.
    # Matches only lines that start a field, e.g. "  tldr = {...}", so words inside
    # titles or authors are never removed.
    def hideCustomBibtex(input)
	  keywords = @context.registers[:site].config['filtered_bibtex_keywords']

	  keywords.each do |keyword|
		input = input.gsub(/^\s*#{Regexp.escape(keyword)}\s*=.*$\n/i, '')
	  end

      return input
    end
  end
end

Liquid::Template.register_filter(Jekyll::HideCustomBibtex)
