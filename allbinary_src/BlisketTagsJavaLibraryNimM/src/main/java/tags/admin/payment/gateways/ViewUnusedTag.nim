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
# package tags.admin.payment.gateways

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    ViewUnusedTag* = ref object of StoreValidationTransformTag

proc newViewUnusedTag*(): ViewUnusedTag
proc initViewUnusedTag*(this: ViewUnusedTag)
method doStartTag*(this: ViewUnusedTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module


proc initViewUnusedTag*(this: ViewUnusedTag) =
        initStoreValidationTransformTag(this)
        discard
        discard

proc newViewUnusedTag*(): ViewUnusedTag =
    result = jnewNamed(ViewUnusedTag(), "tags.admin.payment.gateways.ViewUnusedTag")
    initViewUnusedTag(result)

method doStartTag*(this: ViewUnusedTag): int32 {.discardable.} =
        try:
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    this.setName("Validation User View")
                    this.setObjectFile("views.admin.payment.gateways.SelectNewValidationView")
                    discard
                else:
                    raise newJException("Exception", jstr("No Such View Command: ") & jstr(this.getCommand()))
                return procCall(StoreValidationTransformTag(this).doStartTag())
            raise newJException("Exception", "Command Null")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return StoreValidationTransformTag.SKIP_BODY

when declared(newViewUnusedTagHook0):
    newViewUnusedTagHook0 = proc (): StoreValidationTransformTag = newViewUnusedTag()

