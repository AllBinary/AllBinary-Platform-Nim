# Generated Code Do Not Modify
# package org.allbinary.game.input.analog

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/input/analog/AnalogLocationInput as AnalogLocationInputModule
export AnalogLocationInputModule

type
    AnalogLocationInputFactory* = ref object of JObject
        list*: BasicArrayList

proc newAnalogLocationInputFactory*(): AnalogLocationInputFactory
proc initAnalogLocationInputFactory*(this: AnalogLocationInputFactory)
proc getInstance*(t: typedesc[AnalogLocationInputFactory]): AnalogLocationInputFactory {.discardable.}
method addPlayer*(this: AnalogLocationInputFactory, playerInputId: int32) {.base.}
method getInstanceForPlayer*(this: AnalogLocationInputFactory, playerInputId: int32): AnalogLocationInput {.base, discardable.}
method getList*(this: AnalogLocationInputFactory): BasicArrayList {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var AnalogLocationInputFactory_instanceValue: AnalogLocationInputFactory
var AnalogLocationInputFactory_instanceSet = false
var AnalogLocationInputFactory_instanceFailed = false
proc instance*(t: typedesc[AnalogLocationInputFactory]): AnalogLocationInputFactory =
    if not AnalogLocationInputFactory_instanceSet:
        AnalogLocationInputFactory_instanceSet = true
        try:
            AnalogLocationInputFactory_instanceValue = newAnalogLocationInputFactory()
        except JException:
            AnalogLocationInputFactory_instanceFailed = true
            raise
    elif AnalogLocationInputFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AnalogLocationInputFactory")
    AnalogLocationInputFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAnalogLocationInputFactory(this: AnalogLocationInputFactory) =
    this.list = newBasicArrayListD()
    discard

proc getInstance*(t: typedesc[AnalogLocationInputFactory]): AnalogLocationInputFactory {.discardable.} =
        return AnalogLocationInputFactory.instance

proc initAnalogLocationInputFactory*(this: AnalogLocationInputFactory) =
        this.initFieldsAnalogLocationInputFactory()
        discard

proc newAnalogLocationInputFactory*(): AnalogLocationInputFactory =
    result = jnewNamed(AnalogLocationInputFactory(), "org.allbinary.game.input.analog.AnalogLocationInputFactory")
    initAnalogLocationInputFactory(result)

method addPlayer*(this: AnalogLocationInputFactory, playerInputId: int32) {.base.} =
        var analogLocationInput: AnalogLocationInput = AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT
        if playerInputId < this.list.size():
            analogLocationInput = AnalogLocationInput(JObject(this.list.get(playerInputId)))
        if (jSame(analogLocationInput, AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT)):
            analogLocationInput = newAnalogLocationInput(playerInputId)
            this.list.add(analogLocationInput)

method getInstanceForPlayer*(this: AnalogLocationInputFactory, playerInputId: int32): AnalogLocationInput {.base, discardable.} =
        return AnalogLocationInput(JObject(this.list.get(playerInputId)))

method getList*(this: AnalogLocationInputFactory): BasicArrayList {.base, discardable.} =
        return this.list

when defined(jStaticCheck):
    proc jStaticCheckAnalogLocationInputFactory() {.used.} =
        discard AnalogLocationInputFactory.getInstance()
        discard AnalogLocationInputFactory.instance


when defined(jClinits):
    proc jclinitAnalogLocationInputFactory*() =
        discard AnalogLocationInputFactory.instance


