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
# package org.allbinary.globals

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

type
    UrlGlobalsView* = ref object of DomNodeInterface

proc newUrlGlobalsView*(): UrlGlobalsView
proc initUrlGlobalsView*(this: UrlGlobalsView)
method toXmlNode*(this: UrlGlobalsView, document: Document): Node {.discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/globals/UrlGlobalsData as UrlGlobalsDataModule
export UrlGlobalsDataModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule


proc initUrlGlobalsView*(this: UrlGlobalsView) =
        discard
        discard

proc newUrlGlobalsView*(): UrlGlobalsView =
    result = jnewNamed(UrlGlobalsView(), "org.allbinary.globals.UrlGlobalsView")
    initUrlGlobalsView(result)

method toXmlNode*(this: UrlGlobalsView, document: Document): Node {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(UrlGlobalsData.WEBAPPPATH, URLGLOBALS.getWebappPath())
        var node: Node = ModDomHelper.createNameValueNodes(document, UrlGlobalsData.NAME, hashMap)
        return node

