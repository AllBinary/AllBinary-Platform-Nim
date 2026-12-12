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
# package org.allbinary.business.time.modified

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/time/modified/TimeLastModified as TimeLastModifiedModule
export TimeLastModifiedModule

type
    TimeLastModifiedView* = ref object of DomNodeInterface
        timeLastModified*: TimeLastModified

proc newTimeLastModifiedView*(timeLastModified: TimeLastModified): TimeLastModifiedView
proc newTimeLastModifiedView*(node: Node): TimeLastModifiedView
proc initTimeLastModifiedView*(this: TimeLastModifiedView, timeLastModified: TimeLastModified)
proc initTimeLastModifiedView*(this: TimeLastModifiedView, node: Node)
method toXmlNode*(this: TimeLastModifiedView, document: Document): Node {.discardable.}
method getTimeLastModified*(this: TimeLastModifiedView): TimeLastModified {.base, discardable.}
method setTimeLastModified*(this: TimeLastModifiedView, timeLastModified: TimeLastModified) {.base.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule


# Java field initializers run after the base initializer
proc initFieldsTimeLastModifiedView(this: TimeLastModifiedView) =
    
    discard

proc initTimeLastModifiedView*(this: TimeLastModifiedView, timeLastModified: TimeLastModified) =
        this.initFieldsTimeLastModifiedView()
        this.setTimeLastModified(timeLastModified)

proc newTimeLastModifiedView*(timeLastModified: TimeLastModified): TimeLastModifiedView =
    result = jnewNamed(TimeLastModifiedView(), "org.allbinary.business.time.modified.TimeLastModifiedView")
    initTimeLastModifiedView(result, timeLastModified)

proc initTimeLastModifiedView*(this: TimeLastModifiedView, node: Node) =
        this.initFieldsTimeLastModifiedView()
        this.setTimeLastModified(newTimeLastModified(DomNodeHelper.getTextNodeValue(node)))

proc newTimeLastModifiedView*(node: Node): TimeLastModifiedView =
    result = jnewNamed(TimeLastModifiedView(), "org.allbinary.business.time.modified.TimeLastModifiedView")
    initTimeLastModifiedView(result, node)

method toXmlNode*(this: TimeLastModifiedView, document: Document): Node {.discardable.} =
        return ModDomHelper.createTextNode(document, EntryData.getInstance().TIMECREATED, this.getTimeLastModified().toString())

method getTimeLastModified*(this: TimeLastModifiedView): TimeLastModified {.base, discardable.} =
        return this.timeLastModified

method setTimeLastModified*(this: TimeLastModifiedView, timeLastModified: TimeLastModified) {.base.} =
        this.timeLastModified = timeLastModified

