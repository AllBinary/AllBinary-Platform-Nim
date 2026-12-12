# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule

type
    ABStringComponent* = ref object of JObject

proc newABStringComponent*(backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): ABStringComponent
proc initABStringComponent*(this: ABStringComponent, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor)
method getBackgroundBasicColor*(this: ABStringComponent): BasicColor {.base, discardable.}
method getForegroundBasicColor*(this: ABStringComponent): BasicColor {.base, discardable.}
method setForegroundBasicColor*(this: ABStringComponent, foregroundBasicColor: BasicColor) {.base.}

import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule

var ABStringComponent_NULL_STRING_COMPONENTValue: ABStringComponent
var ABStringComponent_NULL_STRING_COMPONENTSet = false
var ABStringComponent_NULL_STRING_COMPONENTFailed = false
proc NULL_STRING_COMPONENT*(t: typedesc[ABStringComponent]): ABStringComponent =
    if not ABStringComponent_NULL_STRING_COMPONENTSet:
        ABStringComponent_NULL_STRING_COMPONENTSet = true
        try:
            ABStringComponent_NULL_STRING_COMPONENTValue = newABStringComponent(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE)
        except JException:
            ABStringComponent_NULL_STRING_COMPONENTFailed = true
            raise
    elif ABStringComponent_NULL_STRING_COMPONENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ABStringComponent")
    ABStringComponent_NULL_STRING_COMPONENTValue


method getBackgroundBasicColor*(this: ABStringComponent): BasicColor {.base, discardable.} =
        return BasicColorFactory.getInstance().WHITE

proc initABStringComponent*(this: ABStringComponent, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor) =
        discard
        discard

proc newABStringComponent*(backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor): ABStringComponent =
    result = jnewNamed(ABStringComponent(), "org.allbinary.graphics.form.item.ABStringComponent")
    initABStringComponent(result, backgroundBasicColor, foregroundBasicColor)

method getForegroundBasicColor*(this: ABStringComponent): BasicColor {.base, discardable.} =
        return BasicColorFactory.getInstance().WHITE

method setForegroundBasicColor*(this: ABStringComponent, foregroundBasicColor: BasicColor) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckABStringComponent() {.used.} =
        discard ABStringComponent.NULL_STRING_COMPONENT


when defined(jClinits):
    proc jclinitABStringComponent*() =
        discard ABStringComponent.NULL_STRING_COMPONENT


