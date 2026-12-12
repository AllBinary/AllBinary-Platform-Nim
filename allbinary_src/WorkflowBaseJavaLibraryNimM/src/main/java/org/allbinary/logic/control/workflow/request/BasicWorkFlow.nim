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
# package org.allbinary.logic.control.workflow.request

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    BasicWorkFlow* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        workFlowDoc*: Document
        workFlowName*: string
        storeName*: string

proc newBasicWorkFlow*(): BasicWorkFlow
proc newBasicWorkFlow*(hashMap: HashMap, pageContext: PageContext): BasicWorkFlow
proc newBasicWorkFlow*(hashMap: HashMap): BasicWorkFlow
proc initBasicWorkFlow*(this: BasicWorkFlow)
proc initBasicWorkFlow*(this: BasicWorkFlow, hashMap: HashMap, pageContext: PageContext)
proc initBasicWorkFlow*(this: BasicWorkFlow, hashMap: HashMap)
method getName*(this: BasicWorkFlow): string {.base, discardable.}
method getStoreName*(this: BasicWorkFlow): string {.base, discardable.}
method getKey*(this: BasicWorkFlow): JObject {.base, discardable.}
method toVector*(this: BasicWorkFlow): BasicArrayList {.base, discardable.}
method toHashMap*(this: BasicWorkFlow): HashMap {.base, discardable.}
method toXmlNode*(this: BasicWorkFlow, document: Document): Node {.base, discardable.}
method toXmlDoc*(this: BasicWorkFlow): Document {.base, discardable.}
method isValid*(this: BasicWorkFlow): bool {.base, discardable.}
method validationInfo*(this: BasicWorkFlow): string {.base, discardable.}
method toValidationInfoDoc*(this: BasicWorkFlow): Document {.base, discardable.}
method toValidationInfoNode*(this: BasicWorkFlow, document: Document): Node {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/control/workflow/WorkFlowData as WorkFlowDataModule
export WorkFlowDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicWorkFlow(this: BasicWorkFlow) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    discard

proc initBasicWorkFlow*(this: BasicWorkFlow) =
        this.initFieldsBasicWorkFlow()
        this.workFlowName = StringUtil.getInstance().EMPTY_STRING
        this.workFlowDoc = DomDocumentHelper.create()
        var workFlowNode: Node = this.workFlowDoc.createElement(WorkFlowData.getInstance().WORKFLOW)
        this.workFlowDoc.appendChild(workFlowNode)

proc newBasicWorkFlow*(): BasicWorkFlow =
    result = jnewNamed(BasicWorkFlow(), "org.allbinary.logic.control.workflow.request.BasicWorkFlow")
    initBasicWorkFlow(result)

proc initBasicWorkFlow*(this: BasicWorkFlow, hashMap: HashMap, pageContext: PageContext) =
        this.initFieldsBasicWorkFlow()
        var weblisketSession: WeblisketSession = newWeblisketSession(hashMap, pageContext)
        this.storeName = weblisketSession.getStoreName()
        var requestHashMap: HashMap = newRequestParams(pageContext).toHashMap()
        this.workFlowName = jCastString(requestHashMap.get(WorkFlowData.getInstance().NAME))
        this.workFlowDoc = DomDocumentHelper.create(jCastString(requestHashMap.get(WorkFlowData.getInstance().DATA)))

proc newBasicWorkFlow*(hashMap: HashMap, pageContext: PageContext): BasicWorkFlow =
    result = jnewNamed(BasicWorkFlow(), "org.allbinary.logic.control.workflow.request.BasicWorkFlow")
    initBasicWorkFlow(result, hashMap, pageContext)

proc initBasicWorkFlow*(this: BasicWorkFlow, hashMap: HashMap) =
        this.initFieldsBasicWorkFlow()
        this.workFlowName = jCastString(hashMap.get(WorkFlowData.getInstance().NAME))
        this.storeName = jCastString(hashMap.get(StoreFrontData.getInstance().NAME))
        this.workFlowDoc = DomDocumentHelper.create(jCastString(hashMap.get(WorkFlowData.getInstance().DATA)))

proc newBasicWorkFlow*(hashMap: HashMap): BasicWorkFlow =
    result = jnewNamed(BasicWorkFlow(), "org.allbinary.logic.control.workflow.request.BasicWorkFlow")
    initBasicWorkFlow(result, hashMap)

method getName*(this: BasicWorkFlow): string {.base, discardable.} =
        return this.workFlowName

method getStoreName*(this: BasicWorkFlow): string {.base, discardable.} =
        return this.storeName

method getKey*(this: BasicWorkFlow): JObject {.base, discardable.} =
        return JObject(JObject(this.getName()))

method toVector*(this: BasicWorkFlow): BasicArrayList {.base, discardable.} =
        var values: BasicArrayList = newBasicArrayListD()
        values.add(this.workFlowName)
        values.add(this.storeName)
        values.add(XmlDocumentHelper.toString(this.workFlowDoc))
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        values.add(time)
        values.add(time)
        return values

method toHashMap*(this: BasicWorkFlow): HashMap {.base, discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(WorkFlowData.getInstance().NAME, this.workFlowName)
        hashMap.put(StoreFrontData.getInstance().NAME, this.storeName)
        hashMap.put(WorkFlowData.getInstance().DATA, XmlDocumentHelper.toString(this.workFlowDoc))
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        hashMap.put(EntryData.getInstance().LASTMODIFIED, time)
        return hashMap

method toXmlNode*(this: BasicWorkFlow, document: Document): Node {.base, discardable.} =
        try:
            var hashMap: HashMap = this.toHashMap()
            var keySet: Set = hashMap.keySet()
            var node: Node = document.createElement(WorkFlowData.getInstance().WORKFLOW)
            let nameArray: JArray[JObject] = keySet.toArray()
            let size: int32 = nameArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var name: string = jCastString(nameArray[index])
                    var value: string = jCastString(hashMap.get(name))
                    node.appendChild(ModDomHelper.createNameValueNodes(document, name, value))
            return node
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlNode()", e)
            return nil

method toXmlDoc*(this: BasicWorkFlow): Document {.base, discardable.} =
        try:
            return this.workFlowDoc
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlDoc()", e)
            return nil

method isValid*(this: BasicWorkFlow): bool {.base, discardable.} =
        try:
            var returnBoolean: bool = true
            if (jIsNil(this.workFlowName)):
                returnBoolean = false
            return returnBoolean
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: BasicWorkFlow): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if (jIsNil(this.workFlowName)):
                stringBuffer.append("No WorkFlow name specified.")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method toValidationInfoDoc*(this: BasicWorkFlow): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: BasicWorkFlow, document: Document): Node {.base, discardable.} =
        return nil

