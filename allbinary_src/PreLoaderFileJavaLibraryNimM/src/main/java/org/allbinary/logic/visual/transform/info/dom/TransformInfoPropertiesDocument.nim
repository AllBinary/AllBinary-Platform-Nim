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
# package org.allbinary.logic.visual.transform.info.dom

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    TransformInfoPropertiesDocument* = ref object of JObject
        logUtil*: LogUtil
        document*: Document

proc newTransformInfoPropertiesDocument*(filePath: string): TransformInfoPropertiesDocument
proc initTransformInfoPropertiesDocument*(this: TransformInfoPropertiesDocument, filePath: string)
method toTransformInfoPropertiesHashMap*(this: TransformInfoPropertiesDocument): HashMap {.base, discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentFileHelper as DomDocumentFileHelperModule
export DomDocumentFileHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import org/allbinary/logic/visual/transform/info/TransformInfoProperties as TransformInfoPropertiesModule
export TransformInfoPropertiesModule
import org/allbinary/logic/visual/transform/info/TransformInfoPropertiesFactory as TransformInfoPropertiesFactoryModule
export TransformInfoPropertiesFactoryModule
import org/allbinary/logic/visual/transform/info/TransformInfosData as TransformInfosDataModule
export TransformInfosDataModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfoPropertiesDocument(this: TransformInfoPropertiesDocument) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initTransformInfoPropertiesDocument*(this: TransformInfoPropertiesDocument, filePath: string) =
        this.initFieldsTransformInfoPropertiesDocument()
        let xmlFile: AbFile = AbFile.createAbFile(filePath)
        this.document = DomDocumentFileHelper.createDocument(xmlFile)

proc newTransformInfoPropertiesDocument*(filePath: string): TransformInfoPropertiesDocument =
    result = jnewNamed(TransformInfoPropertiesDocument(), "org.allbinary.logic.visual.transform.info.dom.TransformInfoPropertiesDocument")
    initTransformInfoPropertiesDocument(result, filePath)

method toTransformInfoPropertiesHashMap*(this: TransformInfoPropertiesDocument): HashMap {.base, discardable.} =
        try:
            let transformInfoPropertiesHashMap: HashMap = StdUtil.getInstance().createHashMap()
            let transformInfosNode: Node = this.document.getElementsByTagName(TransformInfosData.getInstance().NAME).item(0)
            let transformInfosChildNodeList: NodeList = transformInfosNode.getChildNodes()
            let transformInfoNodeVector: BasicArrayList = DomSearchHelper.getAllNodes(TransformInfoData.getInstance().NAME, transformInfosChildNodeList)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("Size: ") & jstr(transformInfoNodeVector.size()), this, "toTransformInfoPropertiesHashMap()")
            let size: int32 = transformInfoNodeVector.size()
            var node: Node = nil
            var transformInfoProperties: TransformInfoProperties = nil
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    node = Node(JObject(transformInfoNodeVector.get(index)))
                    transformInfoProperties = TransformInfoPropertiesFactory.getInstance().getInstance(node)
                    transformInfoPropertiesHashMap.put(transformInfoProperties.getName(), transformInfoProperties)
            return transformInfoPropertiesHashMap
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, "toTransformInfoPropertiesHashMap()", e)
            return nil

