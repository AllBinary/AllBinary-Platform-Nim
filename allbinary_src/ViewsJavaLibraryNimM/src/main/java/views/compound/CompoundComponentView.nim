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
# package views.compound

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    CompoundComponentView* = ref object of HttpStoreComponentView
        logUtilOfCompoundComponentView*: LogUtil

proc newCompoundComponentView*(transformInfoInterface: TransformInfoInterface): CompoundComponentView
proc initCompoundComponentView*(this: CompoundComponentView, transformInfoInterface: TransformInfoInterface)
method view*(this: CompoundComponentView): string {.discardable.}

import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import views/compound/CompoundTransform as CompoundTransformModule
export CompoundTransformModule


# Java field initializers run after the base initializer
proc initFieldsCompoundComponentView(this: CompoundComponentView) =
    this.logUtilOfCompoundComponentView = LogUtil.getInstance()
    discard

proc initCompoundComponentView*(this: CompoundComponentView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsCompoundComponentView()

proc newCompoundComponentView*(transformInfoInterface: TransformInfoInterface): CompoundComponentView =
    result = jnewNamed(CompoundComponentView(), "views.compound.CompoundComponentView")
    initCompoundComponentView(result, transformInfoInterface)

method view*(this: CompoundComponentView): string {.discardable.} =
        try:
            var success: string = XmlDocumentHelper.toString(this.getDoc())
            var jresult: string = newCompoundTransform(this.getTransformInfoInterface()).translate(success)
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfCompoundComponentView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newCompoundComponentViewHook1):
    newCompoundComponentViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newCompoundComponentView(transformInfoInterface)

