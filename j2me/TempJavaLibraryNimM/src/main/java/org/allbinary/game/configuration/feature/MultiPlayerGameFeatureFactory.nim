# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

{.warning[UnusedImport]: off.}
import allbinary_java

type
    MultiPlayerGameFeatureFactory* = ref object of JObject

proc newMultiPlayerGameFeatureFactory*(): MultiPlayerGameFeatureFactory
proc initMultiPlayerGameFeatureFactory*(this: MultiPlayerGameFeatureFactory)
proc getInstance*(t: typedesc[MultiPlayerGameFeatureFactory]): MultiPlayerGameFeatureFactory {.discardable.}
method addCommands*(this: MultiPlayerGameFeatureFactory, anyType: JObject) {.base.}


var MultiPlayerGameFeatureFactory_instanceValue: MultiPlayerGameFeatureFactory
var MultiPlayerGameFeatureFactory_instanceSet = false
var MultiPlayerGameFeatureFactory_instanceFailed = false
proc instance*(t: typedesc[MultiPlayerGameFeatureFactory]): MultiPlayerGameFeatureFactory =
    if not MultiPlayerGameFeatureFactory_instanceSet:
        MultiPlayerGameFeatureFactory_instanceSet = true
        try:
            MultiPlayerGameFeatureFactory_instanceValue = newMultiPlayerGameFeatureFactory()
        except JException:
            MultiPlayerGameFeatureFactory_instanceFailed = true
            raise
    elif MultiPlayerGameFeatureFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MultiPlayerGameFeatureFactory")
    MultiPlayerGameFeatureFactory_instanceValue


proc getInstance*(t: typedesc[MultiPlayerGameFeatureFactory]): MultiPlayerGameFeatureFactory {.discardable.} =
        return MultiPlayerGameFeatureFactory.instance

proc initMultiPlayerGameFeatureFactory*(this: MultiPlayerGameFeatureFactory) =
        discard
        discard

proc newMultiPlayerGameFeatureFactory*(): MultiPlayerGameFeatureFactory =
    result = jnewNamed(MultiPlayerGameFeatureFactory(), "org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory")
    initMultiPlayerGameFeatureFactory(result)

method addCommands*(this: MultiPlayerGameFeatureFactory, anyType: JObject) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckMultiPlayerGameFeatureFactory() {.used.} =
        discard MultiPlayerGameFeatureFactory.getInstance()
        discard MultiPlayerGameFeatureFactory.instance


when defined(jClinits):
    proc jclinitMultiPlayerGameFeatureFactory*() =
        discard MultiPlayerGameFeatureFactory.instance


