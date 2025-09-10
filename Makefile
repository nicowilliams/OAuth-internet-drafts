%.xml: %.md
	kramdown-rfc2629 --v3 $< > $@.new
	if ! test -s $@ || ! cmp $@ $@.new; then mv $@.new $@; fi
	rm -f $@.new

%.unpg: %.xml
	xml2rfc --v3 --text --no-pagination -o $@ $<

%.txt: %.xml
	xml2rfc --v3 --text -o $@ $<

%.html: %.xml
	xml2rfc --v3 --html -o $@ $<

%.pdf: %.xml
	xml2rfc --v3 --pdf -o $@ $<

.PHONY: all

OUTPUT_FILES = draft-williams-http-bearer-extension.xml  \
	       draft-williams-http-bearer-extension.html \
	       draft-williams-http-bearer-extension.txt  \
	       draft-williams-http-bearer-extension.unpg \
	       draft-williams-http-bearer-extension.pdf

all: $(OUTPUT_FILES)

clean:
	rm -f $(OUTPUT_FILES) draft-williams-http-bearer-extension.xml.new
