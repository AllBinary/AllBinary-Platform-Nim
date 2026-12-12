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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/http/request/RequestMapInterface as RequestMapInterfaceModule
export RequestMapInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/HelperTag as HelperTagModule
export HelperTagModule

type
    MultipartRequestParamForwardHelper* = ref object of JObject
        logUtil*: LogUtil
        pageContext*: PageContext
        requestMapInterface*: RequestMapInterface
        page*: string
        command*: string
        paramVector*: BasicArrayList

proc newMultipartRequestParamForwardHelper*(parentHelperTag: HelperTag, page: string, command: string, paramVector: BasicArrayList, pageContext: PageContext): MultipartRequestParamForwardHelper
proc initMultipartRequestParamForwardHelper*(this: MultipartRequestParamForwardHelper, parentHelperTag: HelperTag, page: string, command: string, paramVector: BasicArrayList, pageContext: PageContext)
method forward*(this: MultipartRequestParamForwardHelper) {.base.}
method getParams*(this: MultipartRequestParamForwardHelper): string {.base, discardable.}
method shouldForward*(this: MultipartRequestParamForwardHelper): bool {.base, discardable.}

import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import admin/taghelpers/InventoryItemViewParentTagHelper as InventoryItemViewParentTagHelperModule
export InventoryItemViewParentTagHelperModule


# Java field initializers run after the base initializer
proc initFieldsMultipartRequestParamForwardHelper(this: MultipartRequestParamForwardHelper) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    
    
    discard

proc initMultipartRequestParamForwardHelper*(this: MultipartRequestParamForwardHelper, parentHelperTag: HelperTag, page: string, command: string, paramVector: BasicArrayList, pageContext: PageContext) =
        this.initFieldsMultipartRequestParamForwardHelper()
        this.pageContext = pageContext
        this.page = page
        this.command = command
        this.paramVector = paramVector
        this.requestMapInterface = InventoryItemViewParentTagHelper.getInstance().getRequestMapInterface(parentHelperTag)

proc newMultipartRequestParamForwardHelper*(parentHelperTag: HelperTag, page: string, command: string, paramVector: BasicArrayList, pageContext: PageContext): MultipartRequestParamForwardHelper =
    result = jnewNamed(MultipartRequestParamForwardHelper(), "admin.taghelpers.MultipartRequestParamForwardHelper")
    initMultipartRequestParamForwardHelper(result, parentHelperTag, page, command, paramVector, pageContext)

method forward*(this: MultipartRequestParamForwardHelper) {.base.} =
        try:
            if this.shouldForward():
                var params: string = this.getParams()
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append(this.page)
                stringBuffer.append(params)
                this.pageContext.forward(stringBuffer.toString())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, "forward()", e)

method getParams*(this: MultipartRequestParamForwardHelper): string {.base, discardable.} =
        let commonSeps: CommonSeps = CommonSeps.getInstance()
        let AMP: string = commonSeps.AMPERSAND
        let QUESTION: string = commonSeps.QUESTION
        let EQUALS: string = commonSeps.EQUALS
        let hashMap: HashMap = this.requestMapInterface.getRequestHashMap()
        var stringBuffer: StringMaker = newStringMaker()
        var size: int32 = this.paramVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var key: string = jCastString(this.paramVector.get(index))
                var value: string = jCastString(hashMap.get(key))
                if index != 0:
                    stringBuffer.append(AMP)
                    discard
                else:
                    stringBuffer.append(QUESTION)
                stringBuffer.append(key)
                stringBuffer.append(EQUALS)
                stringBuffer.append(value)
        return stringBuffer.toString()

method shouldForward*(this: MultipartRequestParamForwardHelper): bool {.base, discardable.} =
        let hashMap: HashMap = this.requestMapInterface.getRequestHashMap()
        var requestCommand: string = jCastString(hashMap.get(GLOBALS2.ADMINCOMMAND))
        if StringValidationUtil.getInstance().isEmpty(this.command) or ((not StringValidationUtil.getInstance().isEmpty(requestCommand)) and jCompareTo(this.command, requestCommand) == 0):
            return true
        return false

