# remeber to install saxonche : pip install saxonche

import saxonche
proc = saxonche.PySaxonProcessor(license=False)
xquery_processor = proc.new_xquery_processor()
file = proc.parse_xml(xml_file_name="ProductsBySupplier.xml")

"""1) Find items with a quantity LARGER THAN 5 items and with a discount LARGER THAN 10%, show
them in descending order of discount.
”"""

print("TASK 1")
xquery_processor.set_context(xdm_item = file)
xquery_processor.set_query_content("for $e in //entry where xs:integer($e/quantity) > 5 and xs:integer($e/discount) > 0.1 order by xs:integer($e/discount) descending return $e")
result = xquery_processor.run_query_to_string()
print(result) # Print the result
xquery_processor.clear_properties()


print("\nTASK 2")
#2) Make a ranked list of tablets ascending their price.
xquery_processor.set_context(xdm_item = file)
xquery_processor.set_query_content("for $e in //entry where $e/category = 'Tablet' order by xs:integer($e/price) ascending return $e")
print(xquery_processor.run_query_to_string())
xquery_processor.clear_properties()

print("\nTASK 3")
#3) Find the product(s) with the biggest discount (so we can promote it accordingly). We chose the three largest discounts. 
xquery_processor.set_context(xdm_item = file)
xquery_processor.set_query_content("(for $e in //entry order by xs:integer($e/discount) descending return $e)[position() <= 3]")
print(xquery_processor.run_query_to_string())
xquery_processor.clear_properties()

print("\nTASK 4")
# 4) Check if the supplier provides “Winovo Thinkpod P16” and if so what is the price. For this questionuse an XPATH statement.
xquery_processor.set_context(xdm_item = file)
xquery_processor.set_query_content("/goods/entry[name = 'Winovo Thinkpod P16']/price")
print(xquery_processor.run_query_to_string())
xquery_processor.clear_properties()

print("\TASK 5")
#5) What is the cheapest item per category.
#Hint: Use a nested for loop and store the minimum price in a variable. This can be solved with 4 lines.
#Hint: Hardcode the categories for now “for $cat in ("Desktop", "Laptop", "Tablet")”"""
xquery_processor.set_context(xdm_item = file)
xquery_processor.set_query_content("""for $cat in distinct-values(//entry/category)
                                        let $min := min(//entry[category = $cat]/number(price))
                                        return
                                         <category name="{$cat}">{
                                        for $e in //entry[category = $cat][number(price) = $min]
                                        return <cheapest id="{$e/@id}" name="{$e/name}" price="{$e/price}"/>
                                        }</category>
                                        """)
print(xquery_processor.run_query_to_string())
xquery_processor.clear_properties()
