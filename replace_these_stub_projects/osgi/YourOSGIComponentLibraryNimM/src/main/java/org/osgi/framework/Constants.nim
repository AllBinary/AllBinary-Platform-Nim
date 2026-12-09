# Generated Code Do Not Modify
# package org.osgi.framework

{.warning[UnusedImport]: off.}
import allbinary_java

type
    Constants* = ref object of JObject

proc newConstants*(): Constants = Constants()

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule

var Constants_BUNDLE_SYMBOLICNAMEValue: string
var Constants_BUNDLE_SYMBOLICNAMESet = false
var Constants_BUNDLE_SYMBOLICNAMEFailed = false
proc BUNDLE_SYMBOLICNAME*(t: typedesc[Constants]): string =
    if not Constants_BUNDLE_SYMBOLICNAMESet:
        Constants_BUNDLE_SYMBOLICNAMESet = true
        try:
            Constants_BUNDLE_SYMBOLICNAMEValue = StringUtil.getInstance().EMPTY_STRING
        except JException:
            Constants_BUNDLE_SYMBOLICNAMEFailed = true
            raise
    elif Constants_BUNDLE_SYMBOLICNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Constants")
    Constants_BUNDLE_SYMBOLICNAMEValue


when defined(jStaticCheck):
    proc jStaticCheckConstants() {.used.} =
        discard Constants.BUNDLE_SYMBOLICNAME


when defined(jClinits):
    proc jclinitConstants*() =
        discard Constants.BUNDLE_SYMBOLICNAME


