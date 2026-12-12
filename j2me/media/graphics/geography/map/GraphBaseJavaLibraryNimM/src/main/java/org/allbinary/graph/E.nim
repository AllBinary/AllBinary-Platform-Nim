# Generated Code Do Not Modify
# package org.allbinary.graph

{.warning[UnusedImport]: off.}
import allbinary_java

type
    E* = ref object of JObject

proc newE*(): E
method newInstance*(this: E): E {.base, discardable.}


var E_eValue: E
var E_eSet = false
var E_eFailed = false
proc e*(t: typedesc[E]): E =
    if not E_eSet:
        E_eSet = true
        try:
            E_eValue = newE()
        except JException:
            E_eFailed = true
            raise
    elif E_eFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class E")
    E_eValue


proc initE*(this: E) =
    discard

proc newE*(): E =
    result = jnewNamed(E(), "org.allbinary.graph.E")
    initE(result)

method newInstance*(this: E): E {.base, discardable.} =
        return E.e

when defined(jStaticCheck):
    proc jStaticCheckE() {.used.} =
        discard E.e


when defined(jClinits):
    proc jclinitE*() =
        discard E.e


