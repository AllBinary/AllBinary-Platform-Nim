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
# package org.allbinary.logic.communication.java.vm.stats

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/communication/java/vm/stats/JvmStatisticsMapping as JvmStatisticsMappingModule
export JvmStatisticsMappingModule

type
    JvmStatisticsView* = ref object of JvmStatisticsMapping

converter jAsDomNodeInterface*(value: JvmStatisticsView): DomNodeInterface = cast[DomNodeInterface](value)
proc newJvmStatisticsView*(): JvmStatisticsView
proc initJvmStatisticsView*(this: JvmStatisticsView)
method toXmlNode*(this: JvmStatisticsView, document: Document): Node {.base, discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/communication/java/vm/stats/JvmStatisticsData as JvmStatisticsDataModule
export JvmStatisticsDataModule


proc initJvmStatisticsView*(this: JvmStatisticsView) =
        initJvmStatisticsMapping(this)

proc newJvmStatisticsView*(): JvmStatisticsView =
    result = jnewNamed(JvmStatisticsView(), "org.allbinary.logic.communication.java.vm.stats.JvmStatisticsView")
    initJvmStatisticsView(result)

method toXmlNode*(this: JvmStatisticsView, document: Document): Node {.base, discardable.} =
        var hashMap: HashMap = this.toHashMap()
        var node: Node = ModDomHelper.createNameValueNodes(document, JvmStatisticsData.NAME, hashMap)
        return node

when declared(newJvmStatisticsViewHook0):
    newJvmStatisticsViewHook0 = proc (): JvmStatisticsMapping = newJvmStatisticsView()

