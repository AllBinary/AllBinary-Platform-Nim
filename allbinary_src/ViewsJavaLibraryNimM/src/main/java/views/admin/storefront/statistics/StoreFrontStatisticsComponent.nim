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
# package views.admin.storefront.statistics

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    StoreFrontStatisticsComponent* = ref object of HttpStoreComponentView
        logUtilOfStoreFrontStatisticsComponent*: LogUtil
        newStoreFrontInterface*: StoreFrontInterface
        domNodeInterface*: DomNodeInterface

proc newStoreFrontStatisticsComponent*(transformInfoInterface: TransformInfoInterface): StoreFrontStatisticsComponent
proc initStoreFrontStatisticsComponent*(this: StoreFrontStatisticsComponent, transformInfoInterface: TransformInfoInterface)
method addDomNodeInterfaces*(this: StoreFrontStatisticsComponent) {.base.}
method view*(this: StoreFrontStatisticsComponent): string {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/statistics/RealTimeStoreFrontStatistics as RealTimeStoreFrontStatisticsModule
export RealTimeStoreFrontStatisticsModule
import org/allbinary/business/context/modules/storefront/statistics/RealTimeStoreFrontStatisticsView as RealTimeStoreFrontStatisticsViewModule
export RealTimeStoreFrontStatisticsViewModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontStatisticsComponent(this: StoreFrontStatisticsComponent) =
    this.logUtilOfStoreFrontStatisticsComponent = LogUtil.getInstance()
    
    
    discard

proc initStoreFrontStatisticsComponent*(this: StoreFrontStatisticsComponent, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsStoreFrontStatisticsComponent()
        this.newStoreFrontInterface = StoreFrontInterface(JObject(StoreFrontFactory.getInstance(transformInfoInterface.getStoreName())))
        this.domNodeInterface = newRealTimeStoreFrontStatisticsView(newRealTimeStoreFrontStatistics(this.newStoreFrontInterface), this.getWeblisketSession().getRole())

proc newStoreFrontStatisticsComponent*(transformInfoInterface: TransformInfoInterface): StoreFrontStatisticsComponent =
    result = jnewNamed(StoreFrontStatisticsComponent(), "views.admin.storefront.statistics.StoreFrontStatisticsComponent")
    initStoreFrontStatisticsComponent(result, transformInfoInterface)

method addDomNodeInterfaces*(this: StoreFrontStatisticsComponent) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this.domNodeInterface)))

method view*(this: StoreFrontStatisticsComponent): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfStoreFrontStatisticsComponent.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newStoreFrontStatisticsComponentHook1):
    newStoreFrontStatisticsComponentHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newStoreFrontStatisticsComponent(transformInfoInterface)

