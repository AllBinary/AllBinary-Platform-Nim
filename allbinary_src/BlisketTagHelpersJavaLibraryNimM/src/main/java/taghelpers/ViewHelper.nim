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
# package taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule
import org/allbinary/logic/visual/transform/data/TransformDocumentInterface as TransformDocumentInterfaceModule
export TransformDocumentInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    ViewHelper* = ref object of TransformInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        abeClientInformation*: AbeClientInformationInterface
        componentInterface*: TransformInterface
        NO_TYPE*: int32

proc newViewHelper*(hashMap: HashMap, pageContext: PageContext): ViewHelper
proc initViewHelper*(this: ViewHelper, hashMap: HashMap, pageContext: PageContext)
method getTypeId*(this: ViewHelper): int32 {.discardable.}
method view*(this: ViewHelper): string {.discardable.}
method toXmlDoc*(this: ViewHelper): Document {.discardable.}
method getViewObject*(this: ViewHelper): TransformInterface {.base, discardable.}
method getTransformInfoInterface*(this: ViewHelper): TransformInfoInterface {.base, discardable.}
method getTransformDocumentInterface*(this: ViewHelper): TransformDocumentInterface {.discardable.}
method setTransformDocumentInterface*(this: ViewHelper, viewDocumentInterface: TransformDocumentInterface)

import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/visual/transform/TransformFactory as TransformFactoryModule
export TransformFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsViewHelper(this: ViewHelper) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    this.NO_TYPE = 0
    discard

proc initViewHelper*(this: ViewHelper, hashMap: HashMap, pageContext: PageContext) =
        this.initFieldsViewHelper()
        this.componentInterface = TransformFactory.getInstance().getInstance(this.abeClientInformation, hashMap, pageContext)

proc newViewHelper*(hashMap: HashMap, pageContext: PageContext): ViewHelper =
    result = jnewNamed(ViewHelper(), "taghelpers.ViewHelper")
    initViewHelper(result, hashMap, pageContext)

method getTypeId*(this: ViewHelper): int32 {.discardable.} =
        return this.NO_TYPE

method view*(this: ViewHelper): string {.discardable.} =
        try:
            return this.componentInterface.view()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to View: "
            if (not jIsNil(this.componentInterface)):
                error = error & jstr(jClassName(this.componentInterface))
                discard
            else:
                error = error & jstr("Unknown")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method toXmlDoc*(this: ViewHelper): Document {.discardable.} =
        try:
            raise newJException("Exception", jstr("Hmm: ") & jstr(this.componentInterface.getTransformDocumentInterface().getDoc()))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to View: "
            if (not jIsNil(this.componentInterface)):
                error = error & jstr(jClassName(this.componentInterface))
                discard
            else:
                error = error & jstr("Unknown")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method getViewObject*(this: ViewHelper): TransformInterface {.base, discardable.} =
        return this.componentInterface

method getTransformInfoInterface*(this: ViewHelper): TransformInfoInterface {.base, discardable.} =
        return this.componentInterface.getTransformInfoInterface()

method getTransformDocumentInterface*(this: ViewHelper): TransformDocumentInterface {.discardable.} =
        return nil

method setTransformDocumentInterface*(this: ViewHelper, viewDocumentInterface: TransformDocumentInterface) =
        return

