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
# package org.allbinary.data.tree.dom

{.warning[UnusedImport]: off.}
import allbinary_java
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    BasicErrorNodeUtil* = ref object of JObject

proc newBasicErrorNodeUtil*(): BasicErrorNodeUtil
proc initBasicErrorNodeUtil*(this: BasicErrorNodeUtil)
proc get*(t: typedesc[BasicErrorNodeUtil], document: Document, errorText: string): Node {.discardable.}

import org/allbinary/business/error/ErrorData as ErrorDataModule
export ErrorDataModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule


proc initBasicErrorNodeUtil*(this: BasicErrorNodeUtil) =
        discard
        discard

proc newBasicErrorNodeUtil*(): BasicErrorNodeUtil =
    result = jnewNamed(BasicErrorNodeUtil(), "org.allbinary.data.tree.dom.BasicErrorNodeUtil")
    initBasicErrorNodeUtil(result)

proc get*(t: typedesc[BasicErrorNodeUtil], document: Document, errorText: string): Node {.discardable.} =
        try:
            var node: Node = document.createElement(ErrorData.getInstance().NAME)
            node.appendChild(ModDomHelper.createNameValueNodes(document, ErrorData.getInstance().TEXT, errorText))
            return node
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise newJException("Exception", "Error Node Creation Failure")

when defined(jStaticCheck):
    proc jStaticCheckBasicErrorNodeUtil() {.used.} =
        discard BasicErrorNodeUtil.get(default(Document), default(string))


