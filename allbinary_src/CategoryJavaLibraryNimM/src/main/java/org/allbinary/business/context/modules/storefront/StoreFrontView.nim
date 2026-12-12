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
# package org.allbinary.business.context.modules.storefront

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule

type
    StoreFrontView* = ref object of DomNodeInterface
        logUtil*: LogUtil
        storeFrontInterface*: StoreFrontInterface

proc newStoreFrontView*(storeFrontInterface: StoreFrontInterface): StoreFrontView
proc initStoreFrontView*(this: StoreFrontView, storeFrontInterface: StoreFrontInterface)
method toXmlNode*(this: StoreFrontView, document: Document): Node {.discardable.}

import org/allbinary/business/user/commerce/inventory/basket/BasketData as BasketDataModule
export BasketDataModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontView(this: StoreFrontView) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initStoreFrontView*(this: StoreFrontView, storeFrontInterface: StoreFrontInterface) =
        this.initFieldsStoreFrontView()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(jstr("Constructing: StoreFrontView for: ") & jstr(storeFrontInterface.getName()), this, commonStrings.GET_INSTANCE)
        this.storeFrontInterface = storeFrontInterface

proc newStoreFrontView*(storeFrontInterface: StoreFrontInterface): StoreFrontView =
    result = jnewNamed(StoreFrontView(), "org.allbinary.business.context.modules.storefront.StoreFrontView")
    initStoreFrontView(result, storeFrontInterface)

method toXmlNode*(this: StoreFrontView, document: Document): Node {.discardable.} =
        var hashMap: HashMap = this.storeFrontInterface.toHashMap()
        var storeFrontData: StoreFrontData = StoreFrontData.getInstance()
        hashMap.put(storeFrontData.CURRENTHOMEHOSTNAME, this.storeFrontInterface.getCurrentHomeHostName())
        hashMap.put(storeFrontData.CURRENTHOMEHOSTNAMEPATH, this.storeFrontInterface.getCurrentHomeHostNamePath())
        hashMap.put(storeFrontData.CURRENTHOSTNAME, this.storeFrontInterface.getCurrentHostName())
        hashMap.put(storeFrontData.CURRENTHOSTNAMEPATH, this.storeFrontInterface.getCurrentHostNamePath())
        hashMap.put(BasketData.NAME, this.storeFrontInterface.getBasketName())
        var node: Node = ModDomHelper.createNameValueNodes(document, storeFrontData.NAME, hashMap)
        return node

