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
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import admin/taghelpers/TagHelper as TagHelperModule
export TagHelperModule

type
    StoreFrontHelper* = ref object of TagHelper
        storeFrontInterface*: StoreFrontInterface
        currentLocation*: string
        currentHomeLocation*: string

proc newStoreFrontHelper*(hashMap: HashMap, pageContext: PageContext): StoreFrontHelper
proc initStoreFrontHelper*(this: StoreFrontHelper, hashMap: HashMap, pageContext: PageContext)
method getCurrentLocation*(this: StoreFrontHelper): string {.base, discardable.}
method getCurrentHomeLocation*(this: StoreFrontHelper): string {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFront as StoreFrontModule
export StoreFrontModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontHelper(this: StoreFrontHelper) =
    
    this.currentLocation = ""
    this.currentHomeLocation = ""
    discard

proc initStoreFrontHelper*(this: StoreFrontHelper, hashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsStoreFrontHelper()
        var storeName: string = jCastString(hashMap.get(StoreFrontData.getInstance().NAME))
        if (not jIsNil(storeName)):
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
            this.currentLocation = newReplace(CommonSeps.getInstance().SPACE, "%20").all(jstr(this.storeFrontInterface.getCurrentHostName()) & jstr(this.storeFrontInterface.getCurrentHostNamePath()))
            this.currentHomeLocation = newReplace(CommonSeps.getInstance().SPACE, "%20").all(jstr(this.storeFrontInterface.getCurrentHomeHostName()) & jstr(this.storeFrontInterface.getCurrentHomeHostNamePath()))
            discard
        else:
            let stringUtil: StringUtil = StringUtil.getInstance()
            this.storeFrontInterface = newStoreFront()
            this.currentLocation = stringUtil.EMPTY_STRING
            this.currentHomeLocation = stringUtil.EMPTY_STRING

proc newStoreFrontHelper*(hashMap: HashMap, pageContext: PageContext): StoreFrontHelper =
    result = jnewNamed(StoreFrontHelper(), "admin.taghelpers.StoreFrontHelper")
    initStoreFrontHelper(result, hashMap, pageContext)

method getCurrentLocation*(this: StoreFrontHelper): string {.base, discardable.} =
        return this.currentLocation

method getCurrentHomeLocation*(this: StoreFrontHelper): string {.base, discardable.} =
        return this.currentHomeLocation

when declared(newStoreFrontHelperHook2):
    newStoreFrontHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): TagHelper = newStoreFrontHelper(hashMap, pageContext)

