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
# package org.allbinary.business.advertisement.affiliate.sales

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule

type
    AffiliateSales* = ref object of JObject

proc newAffiliateSales*(): AffiliateSales
proc initAffiliateSales*(this: AffiliateSales)
method isValid*(this: AffiliateSales): bool {.base, discardable.}



proc initAffiliateSales*(this: AffiliateSales) =
        discard
        discard

proc newAffiliateSales*(): AffiliateSales =
    result = jnewNamed(AffiliateSales(), "org.allbinary.business.advertisement.affiliate.sales.AffiliateSales")
    initAffiliateSales(result)

method isValid*(this: AffiliateSales): bool {.base, discardable.} =
        return true

