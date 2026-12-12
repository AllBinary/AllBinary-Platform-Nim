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
# package views.admin.workflow

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    WorkFlowsView* = ref object of HttpStoreComponentView
        logUtilOfWorkFlowsView*: LogUtil
        workFlowsVector*: BasicArrayList

converter jAsDomNodeInterface*(value: WorkFlowsView): DomNodeInterface = cast[DomNodeInterface](value)
proc newWorkFlowsView*(transformInfoInterface: TransformInfoInterface): WorkFlowsView
proc initWorkFlowsView*(this: WorkFlowsView, transformInfoInterface: TransformInfoInterface)
method addDomNodeInterfaces*(this: WorkFlowsView) {.base.}
method view*(this: WorkFlowsView): string {.discardable.}
method toXmlNode*(this: WorkFlowsView, document: Document): Node {.base, discardable.}

import org/allbinary/data/tables/workflow/WorkFlowEntityFactory as WorkFlowEntityFactoryModule
export WorkFlowEntityFactoryModule
import org/allbinary/logic/control/workflow/WorkFlowData as WorkFlowDataModule
export WorkFlowDataModule
import org/allbinary/logic/control/workflow/WorkFlowInterface as WorkFlowInterfaceModule
export WorkFlowInterfaceModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsWorkFlowsView(this: WorkFlowsView) =
    this.logUtilOfWorkFlowsView = LogUtil.getInstance()
    
    discard

proc initWorkFlowsView*(this: WorkFlowsView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsWorkFlowsView()
        this.workFlowsVector = WorkFlowEntityFactory.getInstance().create2().get(this.getWeblisketSession().getStoreName())

proc newWorkFlowsView*(transformInfoInterface: TransformInfoInterface): WorkFlowsView =
    result = jnewNamed(WorkFlowsView(), "views.admin.workflow.WorkFlowsView")
    initWorkFlowsView(result, transformInfoInterface)

method addDomNodeInterfaces*(this: WorkFlowsView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: WorkFlowsView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfWorkFlowsView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method toXmlNode*(this: WorkFlowsView, document: Document): Node {.base, discardable.} =
        try:
            var node: Node = document.createElement(WorkFlowData.getInstance().WORKFLOWS)
            let size: int32 = this.workFlowsVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var workFlowInterface: WorkFlowInterface = WorkFlowInterface(JObject(this.workFlowsVector.get(index)))
            return node
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfWorkFlowsView.put(this.commonStrings.EXCEPTION, this, "toXmlNode()", e)
            return nil

when declared(newWorkFlowsViewHook1):
    newWorkFlowsViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newWorkFlowsView(transformInfoInterface)

