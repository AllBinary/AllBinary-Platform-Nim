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
# package tags.generic.basket

{.warning[UnusedImport]: off.}
import allbinary_java
import tags/StoreValidationTransformTag as StoreValidationTransformTagModule
export StoreValidationTransformTagModule

type
    BasketTag* = ref object of StoreValidationTransformTag

proc newBasketTag*(): BasketTag
proc initBasketTag*(this: BasketTag)
method doStartTag*(this: BasketTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module


proc initBasketTag*(this: BasketTag) =
        initStoreValidationTransformTag(this)
        discard
        discard

proc newBasketTag*(): BasketTag =
    result = jnewNamed(BasketTag(), "tags.generic.basket.BasketTag")
    initBasketTag(result)

method doStartTag*(this: BasketTag): int32 {.discardable.} =
        try:
            this.setName("Basic Basket View")
            this.setObjectFile("views.generic.basket.ValidationView")
            if (not jIsNil(this.getCommand())):
                if this.getCommand().compareTo(GLOBALS2.VIEW) == 0:
                    discard
                else:
                    raise newJException("Exception", jstr("No Such View Command: ") & jstr(this.getCommand()))
                return procCall(StoreValidationTransformTag(this).doStartTag())
            raise newJException("Exception", "Command Null")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return StoreValidationTransformTag.SKIP_BODY

when declared(newBasketTagHook0):
    newBasketTagHook0 = proc (): StoreValidationTransformTag = newBasketTag()

