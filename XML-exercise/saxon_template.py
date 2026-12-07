# remeber to install saxonche : pip install saxonche

import saxonche
proc = saxonche.PySaxonProcessor(license=False)
xquery_processor = proc.new_xquery_processor()
file = proc.parse_xml(xml_file_name="ProductsBySupplier.xml")
xquery_processor.set_context(xdm_item = file)

xquery_processor.set_query_content(" \
your/query \
") # Replace with your query

result = xquery_processor.run_query_to_string()
print(result) # Print the result?
xquery_processor.clear_properties()


# run several queries, set context and clear at the end
xquery_processor.set_context(xdm_item = file)
xquery_processor.set_query_content("""... next query ...""")
print(xquery_processor.run_query_to_string())
xquery_processor.clear_properties()