#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.business.time.created

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/time/created/TimeCreated as TimeCreatedModule
export TimeCreatedModule

type
    TimeCreatedView* = ref object of DomNodeInterface
        timeCreated*: TimeCreated

proc newTimeCreatedView*(timeCreated: TimeCreated): TimeCreatedView
proc newTimeCreatedView*(node: Node): TimeCreatedView
proc initTimeCreatedView*(this: TimeCreatedView, timeCreated: TimeCreated)
proc initTimeCreatedView*(this: TimeCreatedView, node: Node)
method toXmlNode*(this: TimeCreatedView, document: Document): Node {.discardable.}
method getTimeCreated*(this: TimeCreatedView): TimeCreated {.base, discardable.}
method setTimeCreated*(this: TimeCreatedView, timeCreated: TimeCreated) {.base.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule


# Java field initializers run after the base initializer
proc initFieldsTimeCreatedView(this: TimeCreatedView) =
    
    discard

proc initTimeCreatedView*(this: TimeCreatedView, timeCreated: TimeCreated) =
        this.initFieldsTimeCreatedView()
        this.setTimeCreated(timeCreated)

proc newTimeCreatedView*(timeCreated: TimeCreated): TimeCreatedView =
    result = jnewNamed(TimeCreatedView(), "org.allbinary.business.time.created.TimeCreatedView")
    initTimeCreatedView(result, timeCreated)

proc initTimeCreatedView*(this: TimeCreatedView, node: Node) =
        this.initFieldsTimeCreatedView()
        this.setTimeCreated(newTimeCreated(DomNodeHelper.getTextNodeValue(node)))

proc newTimeCreatedView*(node: Node): TimeCreatedView =
    result = jnewNamed(TimeCreatedView(), "org.allbinary.business.time.created.TimeCreatedView")
    initTimeCreatedView(result, node)

method toXmlNode*(this: TimeCreatedView, document: Document): Node {.discardable.} =
        return ModDomHelper.createTextNode(document, EntryData.getInstance().TIMECREATED, this.getTimeCreated().toString())

method getTimeCreated*(this: TimeCreatedView): TimeCreated {.base, discardable.} =
        return this.timeCreated

method setTimeCreated*(this: TimeCreatedView, timeCreated: TimeCreated) {.base.} =
        this.timeCreated = timeCreated

