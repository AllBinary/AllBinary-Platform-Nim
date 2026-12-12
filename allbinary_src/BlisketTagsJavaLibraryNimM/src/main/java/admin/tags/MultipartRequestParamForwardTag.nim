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
# package admin.tags

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import tags/CustomTagSupport as CustomTagSupportModule
export CustomTagSupportModule

type
    MultipartRequestParamForwardTag* = ref object of CustomTagSupport
        page*: string
        command*: string
        paramVector*: BasicArrayList

proc newMultipartRequestParamForwardTag*(): MultipartRequestParamForwardTag
method setPage*(this: MultipartRequestParamForwardTag, page: string)
method setCommand*(this: MultipartRequestParamForwardTag, command: string)
method setParamVector*(this: MultipartRequestParamForwardTag, paramVector: BasicArrayList)
method doStartTag*(this: MultipartRequestParamForwardTag): int32 {.discardable.}

import admin/taghelpers/MultipartRequestParamForwardHelper as MultipartRequestParamForwardHelperModule
export MultipartRequestParamForwardHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import tags/HelperTag as HelperTagModule
export HelperTagModule
import admin/tags/ParentInventoryTagHelper as ParentInventoryTagHelperModule
export ParentInventoryTagHelperModule
import admin/tags/AbTagData as AbTagDataModule
export AbTagDataModule


# Java field initializers run after the base initializer
proc initFieldsMultipartRequestParamForwardTag(this: MultipartRequestParamForwardTag) =
    this.page = ""
    this.command = ""
    
    discard

proc initMultipartRequestParamForwardTag*(this: MultipartRequestParamForwardTag) =
    initCustomTagSupport(this)
    this.initFieldsMultipartRequestParamForwardTag()

proc newMultipartRequestParamForwardTag*(): MultipartRequestParamForwardTag =
    result = jnewNamed(MultipartRequestParamForwardTag(), "admin.tags.MultipartRequestParamForwardTag")
    initMultipartRequestParamForwardTag(result)

method setPage*(this: MultipartRequestParamForwardTag, page: string) =
        this.page = page

method setCommand*(this: MultipartRequestParamForwardTag, command: string) =
        this.command = command

method setParamVector*(this: MultipartRequestParamForwardTag, paramVector: BasicArrayList) =
        this.paramVector = paramVector

method doStartTag*(this: MultipartRequestParamForwardTag): int32 {.discardable.} =
        try:
            var parentTag: HelperTag = HelperTag(JObject(this.getParent()))
            ParentInventoryTagHelper.getInstance().isValid(this, parentTag)
            var hashMap: HashMap = StdUtil.getInstance().createHashMap()
            hashMap.put(AbTagData.PARENT, parentTag)
            var multipartRequestParamForwardHelper: MultipartRequestParamForwardHelper = newMultipartRequestParamForwardHelper(parentTag, this.page, this.command, this.paramVector, this.pageContext)
            multipartRequestParamForwardHelper.forward()
            return Tag.SKIP_BODY
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return Tag.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return Tag.SKIP_BODY

when declared(newMultipartRequestParamForwardTagHook0):
    newMultipartRequestParamForwardTagHook0 = proc (): CustomTagSupport = newMultipartRequestParamForwardTag()

