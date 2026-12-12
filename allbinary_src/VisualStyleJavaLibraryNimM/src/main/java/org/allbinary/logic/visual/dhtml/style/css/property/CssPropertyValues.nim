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
# package org.allbinary.logic.visual.dhtml.style.css.property

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    CssPropertyValues* = ref object of DomNodeInterface
        logUtil*: LogUtil
        propertyValueVector*: BasicArrayList

proc newCssPropertyValues*(): CssPropertyValues
proc newCssPropertyValues*(node: Node): CssPropertyValues
proc initCssPropertyValues*(this: CssPropertyValues)
proc initCssPropertyValues*(this: CssPropertyValues, node: Node)
method toHashMap*(this: CssPropertyValues): HashMap {.base, discardable.}
method toXmlNode*(this: CssPropertyValues, document: Document): Node {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tree/dom/DomData as DomDataModule
export DomDataModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/dhtml/style/css/property/CssPropertyValueData as CssPropertyValueDataModule
export CssPropertyValueDataModule
import org/allbinary/logic/visual/dhtml/style/css/property/CssPropertyData as CssPropertyDataModule
export CssPropertyDataModule


# Java field initializers run after the base initializer
proc initFieldsCssPropertyValues(this: CssPropertyValues) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initCssPropertyValues*(this: CssPropertyValues) =
        this.initFieldsCssPropertyValues()
        this.propertyValueVector = newBasicArrayListD()

proc newCssPropertyValues*(): CssPropertyValues =
    result = jnewNamed(CssPropertyValues(), "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValues")
    initCssPropertyValues(result)

proc initCssPropertyValues*(this: CssPropertyValues, node: Node) =
        this.initFieldsCssPropertyValues()
        var indexPropertyValueHashMap: HashMap = StdUtil.getInstance().createHashMap()
        this.propertyValueVector = newBasicArrayListD()
        var cssPropertyNodeVector: BasicArrayList = DomSearchHelper.getAllNodes(CssPropertyValueData.getInstance().NAME, node.getChildNodes())
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STYLE):
            this.logUtil.putF(jstr("Number Of Properties: ") & jstr(cssPropertyNodeVector.size()), this, "CssProperties()")
        let size: int32 = cssPropertyNodeVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var cssPropertyValueNode: Node = Node(JObject(cssPropertyNodeVector.get(index)))
                var valueNode: Node = DomSearchHelper.getNode(DomData.VALUE, cssPropertyValueNode.getChildNodes())
                var propertyValue: string = DomNodeHelper.getTextNodeValue(valueNode)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STYLE):
                    this.logUtil.putF(jstr("Property Value: ") & jstr(propertyValue), this, "CssProperties()")
                var indexNode: Node = DomSearchHelper.getNode(DomData.INDEX, cssPropertyValueNode.getChildNodes())
                var indexValue: string = DomNodeHelper.getTextNodeValue(indexNode)
                indexPropertyValueHashMap.put(indexValue, propertyValue)
        let size2: int32 = indexPropertyValueHashMap.keySet().size()
        block:
            var index: int32 = 0
            while index < size2:
                defer: index = index +% 1
                var indexInt: int32 = index
                var propertyValue: string = jCastString(indexPropertyValueHashMap.get(indexInt.toString()))
                this.propertyValueVector.add(propertyValue)

proc newCssPropertyValues*(node: Node): CssPropertyValues =
    result = jnewNamed(CssPropertyValues(), "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValues")
    initCssPropertyValues(result, node)

method toHashMap*(this: CssPropertyValues): HashMap {.base, discardable.} =
        let commonSeps: CommonSeps = CommonSeps.getInstance()
        let cssPropertyValueData: CssPropertyValueData = CssPropertyValueData.getInstance()
        let hashMap: HashMap = StdUtil.getInstance().createHashMap()
        let stringBuffer: StringMaker = newStringMaker()
        let size: int32 = this.propertyValueVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var value: string = jCastString(this.propertyValueVector.get(index))
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append(cssPropertyValueData.NAME)
                stringBuffer.append(commonSeps.BRACKET_OPEN)
                stringBuffer.appendint(index)
                stringBuffer.append(commonSeps.BRACKET_CLOSE)
                hashMap.put(stringBuffer.toString(), value)
                index = index +% 1
        return hashMap

method toXmlNode*(this: CssPropertyValues, document: Document): Node {.discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            var hashMap: HashMap = this.toHashMap()
            this.logUtil.putF(jstr("CssPropertyValues HashMap: ") & jstr(hashMap.toString()), this, "toXmlNode()")
        return ModDomHelper.createNameValueIndexNodes(document, CssPropertyData.getInstance().VALUES, CssPropertyValueData.getInstance().NAME, this.propertyValueVector)

