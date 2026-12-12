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
# package org.allbinary.logic.visual.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    TransformInfoInterfaceView* = ref object of DomNodeInterface
        transformInfoInterface*: TransformInfoInterface

proc newTransformInfoInterfaceView*(transformInfoInterface: TransformInfoInterface): TransformInfoInterfaceView
proc initTransformInfoInterfaceView*(this: TransformInfoInterfaceView, transformInfoInterface: TransformInfoInterface)
method toXmlNode*(this: TransformInfoInterfaceView, document: Document): Node {.discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfoInterfaceView(this: TransformInfoInterfaceView) =
    
    discard

proc initTransformInfoInterfaceView*(this: TransformInfoInterfaceView, transformInfoInterface: TransformInfoInterface) =
        this.initFieldsTransformInfoInterfaceView()
        this.transformInfoInterface = transformInfoInterface

proc newTransformInfoInterfaceView*(transformInfoInterface: TransformInfoInterface): TransformInfoInterfaceView =
    result = jnewNamed(TransformInfoInterfaceView(), "org.allbinary.logic.visual.transform.info.TransformInfoInterfaceView")
    initTransformInfoInterfaceView(result, transformInfoInterface)

method toXmlNode*(this: TransformInfoInterfaceView, document: Document): Node {.discardable.} =
        return ModDomHelper.createNameValueNodes(document, TransformInfoData.getInstance().NAME, this.transformInfoInterface.toHashMap())

