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
# package workflows.template.data

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/control/workflow/StoreWorkFlowInterface as StoreWorkFlowInterfaceModule
export StoreWorkFlowInterfaceModule
import workflows/template/data/BasicWorkFlow as BasicWorkFlowModule
export BasicWorkFlowModule

type
    BasicStoreWorkFlow* = ref object of BasicWorkFlow

converter jAsStoreWorkFlowInterface*(value: BasicStoreWorkFlow): StoreWorkFlowInterface = cast[StoreWorkFlowInterface](value)
converter jAsWorkFlowInterface*(value: BasicStoreWorkFlow): WorkFlowInterface = cast[WorkFlowInterface](value)
proc newBasicStoreWorkFlow*(propertiesHashMap: HashMap, pageContext: PageContext): BasicStoreWorkFlow
proc initBasicStoreWorkFlow*(this: BasicStoreWorkFlow, propertiesHashMap: HashMap, pageContext: PageContext)
method getStoreName*(this: BasicStoreWorkFlow): string {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule


proc initBasicStoreWorkFlow*(this: BasicStoreWorkFlow, propertiesHashMap: HashMap, pageContext: PageContext) =
        initBasicWorkFlow(this, propertiesHashMap, pageContext)

proc newBasicStoreWorkFlow*(propertiesHashMap: HashMap, pageContext: PageContext): BasicStoreWorkFlow =
    result = jnewNamed(BasicStoreWorkFlow(), "workflows.template.data.BasicStoreWorkFlow")
    initBasicStoreWorkFlow(result, propertiesHashMap, pageContext)

method getStoreName*(this: BasicStoreWorkFlow): string {.base, discardable.} =
        return jCastString(this.getPropertiesHashMap().get(StoreFrontData.getInstance().NAME))

when declared(newBasicStoreWorkFlowHook2):
    newBasicStoreWorkFlowHook2 = proc (propertiesHashMap: HashMap, pageContext: PageContext): BasicWorkFlow = newBasicStoreWorkFlow(propertiesHashMap, pageContext)

