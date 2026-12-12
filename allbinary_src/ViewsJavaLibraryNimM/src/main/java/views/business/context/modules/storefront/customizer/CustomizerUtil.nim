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
# package views.business.context.modules.storefront.customizer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    CustomizerUtil* = ref object of JObject
        logUtil*: LogUtil

proc newCustomizerUtil*(): CustomizerUtil
proc initCustomizerUtil*(this: CustomizerUtil)
proc getInstance*(t: typedesc[CustomizerUtil]): CustomizerUtil {.discardable.}
method getTransformInfoInterfaceToCustomize*(this: CustomizerUtil, customizerTransformInfoInterface: TransformInfoInterface, transformInfoInterface: TransformInfoInterface): TransformInfoInterface {.base, discardable.}
method getTransformInfoObjectConfigComponentNodesToCustomize*(this: CustomizerUtil, customizerTransformInfoInterface: TransformInfoInterface, transformInfoInterface: TransformInfoInterface): BasicArrayList {.base, discardable.}
method getTransformInfoObjectConfigComponentNodes*(this: CustomizerUtil, transformInfoInterface: TransformInfoInterface): BasicArrayList {.base, discardable.}
method getTransformInfoObjectConfigGroupComponentNodes*(this: CustomizerUtil, transformInfoInterface: TransformInfoInterface): BasicArrayList {.base, discardable.}
method insert*(this: CustomizerUtil, transformInfoInterface: TransformInfoInterface, domNodeInterface: DomNodeInterface) {.base.}
method write*(this: CustomizerUtil, specifiedTransformInfoInterface: TransformInfoInterface, documentString: string) {.base.}
method getViewDataForComponentsInObjectConfig*(this: CustomizerUtil, transformInfoInterface: TransformInfoInterface): Document {.base, discardable.}

import org/allbinary/data/tables/transform/info/TransformInfoEntity as TransformInfoEntityModule
export TransformInfoEntityModule
import org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder as TransformInfoEntityBuilderModule
export TransformInfoEntityBuilderModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/info/TransformInfo as TransformInfoModule
export TransformInfoModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface as TransformInfoObjectConfigInterfaceModule
export TransformInfoObjectConfigInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var CustomizerUtil_instanceValue: CustomizerUtil
var CustomizerUtil_instanceSet = false
var CustomizerUtil_instanceFailed = false
proc instance*(t: typedesc[CustomizerUtil]): CustomizerUtil =
    if not CustomizerUtil_instanceSet:
        CustomizerUtil_instanceSet = true
        try:
            CustomizerUtil_instanceValue = newCustomizerUtil()
        except JException:
            CustomizerUtil_instanceFailed = true
            raise
    elif CustomizerUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CustomizerUtil")
    CustomizerUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsCustomizerUtil(this: CustomizerUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[CustomizerUtil]): CustomizerUtil {.discardable.} =
        return CustomizerUtil.instance

proc initCustomizerUtil*(this: CustomizerUtil) =
        this.initFieldsCustomizerUtil()
        discard

proc newCustomizerUtil*(): CustomizerUtil =
    result = jnewNamed(CustomizerUtil(), "views.business.context.modules.storefront.customizer.CustomizerUtil")
    initCustomizerUtil(result)

method getTransformInfoInterfaceToCustomize*(this: CustomizerUtil, customizerTransformInfoInterface: TransformInfoInterface, transformInfoInterface: TransformInfoInterface): TransformInfoInterface {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("View Name: ") & jstr(customizerTransformInfoInterface.getName()), this, "getTransformInfoInterfaceToCustomize()")
        var transformInfoEntityInterface: TransformInfoEntity = TransformInfoEntityBuilder.getInstance()
        var viewName: string = transformInfoInterface.getName()
        var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(customizerTransformInfoInterface))
        var customizedTransformInfoInterface: TransformInfoInterface = transformInfoEntityInterface.get(viewName, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
        return customizedTransformInfoInterface

method getTransformInfoObjectConfigComponentNodesToCustomize*(this: CustomizerUtil, customizerTransformInfoInterface: TransformInfoInterface, transformInfoInterface: TransformInfoInterface): BasicArrayList {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("View Name: ") & jstr(customizerTransformInfoInterface.getName()), this, "getTransformInfoObjectConfigComponentNodesToCustomize()")
        var transformInfoEntityInterface: TransformInfoEntity = TransformInfoEntityBuilder.getInstance()
        var viewName: string = transformInfoInterface.getName()
        var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(customizerTransformInfoInterface))
        var customizedTransformInfoInterface: TransformInfoInterface = transformInfoEntityInterface.get(viewName, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
        return this.getTransformInfoObjectConfigComponentNodes(customizedTransformInfoInterface)

method getTransformInfoObjectConfigComponentNodes*(this: CustomizerUtil, transformInfoInterface: TransformInfoInterface): BasicArrayList {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, "getTransformInfoObjectConfigComponentNodes()")
        var transformInfoObjectConfigInterface: TransformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface()
        return transformInfoObjectConfigInterface.getTransforms()

method getTransformInfoObjectConfigGroupComponentNodes*(this: CustomizerUtil, transformInfoInterface: TransformInfoInterface): BasicArrayList {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, "getTransformInfoObjectConfigComponentNodes()")
        var transformInfoObjectConfigInterface: TransformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface()
        return transformInfoObjectConfigInterface.getGroupTransforms()

method insert*(this: CustomizerUtil, transformInfoInterface: TransformInfoInterface, domNodeInterface: DomNodeInterface) {.base.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, "insert()")
        var transformInfoEntityInterface: TransformInfoEntity = TransformInfoEntityBuilder.getInstance()
        var allViewsToBeModified: BasicArrayList = this.getTransformInfoObjectConfigGroupComponentNodes(transformInfoInterface)
        var document: Document = DomDocumentHelper.create()
        document.appendChild(domNodeInterface.toXmlNode(document))
        var documentString: string = XmlDocumentHelper.toString(document)
        var stringBuffer: StringMaker = newStringMaker()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            stringBuffer.append("Total Views For Modification: ")
            stringBuffer.appendint(allViewsToBeModified.size())
            stringBuffer.append(" New Xml/Data: ")
            stringBuffer.append(documentString)
            this.logUtil.putF(stringBuffer.toString(), this, "insert()")
        transformInfoInterface.setData(documentString)
        let size: int32 = allViewsToBeModified.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var transformInfo: TransformInfo = TransformInfo(JObject(allViewsToBeModified.get(index)))
                var viewNameOfViewToBeModified: string = transformInfo.getName()
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append(transformInfoInterface.getName())
                    stringBuffer.append(" is modifying view: ")
                    stringBuffer.append(viewNameOfViewToBeModified)
                    this.logUtil.putF(stringBuffer.toString(), this, "insert()")
                var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(transformInfoInterface))
                var specifiedTransformInfoInterface: TransformInfoInterface = transformInfoEntityInterface.get(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
                if (jIsNil(specifiedTransformInfoInterface)):
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        stringBuffer.delete(0, stringBuffer.length())
                        stringBuffer.append(transformInfoInterface.getName())
                        stringBuffer.append(" is unable to add data to view: ")
                        stringBuffer.append(viewNameOfViewToBeModified)
                        stringBuffer.append(" since it does not exist")
                        this.logUtil.putF(stringBuffer.toString(), this, "insert()")
                else:
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        this.logUtil.putF(jstr(jstr(transformInfoInterface.getName()) & jstr(" is adding data to view: ")) & jstr(viewNameOfViewToBeModified), this, "insert()")
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        stringBuffer.delete(0, stringBuffer.length())
                        stringBuffer.append(viewNameOfViewToBeModified)
                        stringBuffer.append(" is changing data in ")
                        stringBuffer.append(specifiedTransformInfoInterface.getDataFilePath().toString())
                        stringBuffer.append(" to the following data:\n")
                        stringBuffer.append(documentString)
                        this.logUtil.putF(stringBuffer.toString(), this, "insert()")
                    this.write(specifiedTransformInfoInterface, documentString)

method write*(this: CustomizerUtil, specifiedTransformInfoInterface: TransformInfoInterface, documentString: string) {.base.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("View Name: ") & jstr(specifiedTransformInfoInterface.getName()), this, "write()")
        var transformInfoEntityInterface: TransformInfoEntity = TransformInfoEntityBuilder.getInstance()
        specifiedTransformInfoInterface.setData(documentString)
        transformInfoEntityInterface.update(specifiedTransformInfoInterface.toHashMap())

method getViewDataForComponentsInObjectConfig*(this: CustomizerUtil, transformInfoInterface: TransformInfoInterface): Document {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, "getViewDataForComponentsInObjectConfig()")
        var transformInfoObjectConfigInterface: TransformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface()
        var allViewsToBeModified: BasicArrayList = transformInfoObjectConfigInterface.getGroupTransforms()
        var transformInfoEntityInterface: TransformInfoEntity = TransformInfoEntityBuilder.getInstance()
        let size: int32 = allViewsToBeModified.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var nextTransformInfoInterface: TransformInfo = TransformInfo(JObject(allViewsToBeModified.get(index)))
                var viewNameOfViewToBeModified: string = nextTransformInfoInterface.getName()
                var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(transformInfoInterface))
                var specifiedTransformInfoInterface: TransformInfoInterface = transformInfoEntityInterface.get(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
                return specifiedTransformInfoInterface.getDataDocument()
        raise newJException("Exception", "No Components Specified in ObjectConfig")

when defined(jStaticCheck):
    proc jStaticCheckCustomizerUtil() {.used.} =
        discard CustomizerUtil.getInstance()
        discard CustomizerUtil.instance


when defined(jClinits):
    proc jclinitCustomizerUtil*() =
        discard CustomizerUtil.instance


