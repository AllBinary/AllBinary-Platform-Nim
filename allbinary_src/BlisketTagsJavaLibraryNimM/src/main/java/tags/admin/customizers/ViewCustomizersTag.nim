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
# package tags.admin.customizers

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    ViewCustomizersTag* = ref object of StoreValidationTransformTag

proc newViewCustomizersTag*(): ViewCustomizersTag
proc initViewCustomizersTag*(this: ViewCustomizersTag)
method doStartTag*(this: ViewCustomizersTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule


proc initViewCustomizersTag*(this: ViewCustomizersTag) =
        initStoreValidationTransformTag(this)
        discard
        discard

proc newViewCustomizersTag*(): ViewCustomizersTag =
    result = jnewNamed(ViewCustomizersTag(), "tags.admin.customizers.ViewCustomizersTag")
    initViewCustomizersTag(result)

method doStartTag*(this: ViewCustomizersTag): int32 {.discardable.} =
        try:
            this.setName("Add Validation Customizers View")
            this.setObjectFile("views.admin.customizers.CustomizersValidationView")
            return procCall(StoreValidationTransformTag(this).doStartTag())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return StoreValidationTransformTag.SKIP_BODY

when declared(newViewCustomizersTagHook0):
    newViewCustomizersTagHook0 = proc (): StoreValidationTransformTag = newViewCustomizersTag()

