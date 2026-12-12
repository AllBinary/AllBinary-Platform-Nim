# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ABImageStringItem* = ref object of JObject

proc newABImageStringItem*(): ABImageStringItem



proc initABImageStringItem*(this: ABImageStringItem) =
    discard

proc newABImageStringItem*(): ABImageStringItem =
    result = jnewNamed(ABImageStringItem(), "org.allbinary.graphics.form.item.ABImageStringItem")
    initABImageStringItem(result)

