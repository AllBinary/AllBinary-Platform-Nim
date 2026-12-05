# Generated Code Do Not Modify
# package org.osgi.framework

{.warning[UnusedImport]: off.}
import allbinary_java

type
    Bundle* = ref object of JObject

proc newBundle*(): Bundle = Bundle()

import org/osgi/framework/BundleException as BundleExceptionModule
export BundleExceptionModule


method getSymbolicName*(this: Bundle): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSymbolicName")

method start*(this: Bundle) {.base.} =
        raise newJException("AbstractMethodError", "start")

method start*(this: Bundle, options: int32) {.base.} =
        raise newJException("AbstractMethodError", "start")

