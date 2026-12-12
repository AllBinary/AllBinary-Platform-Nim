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
import java/io/InputStream as InputStreamModule
export InputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/AbTransformer as AbTransformerModule
export AbTransformerModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    CompoundTransform* = ref object of AbTransformer
        logUtilOfCompoundTransform*: LogUtil
        abeClientInformation*: AbeClientInformationInterface

proc newCompoundTransform*(transformInfoInterface: TransformInfoInterface): CompoundTransform
proc initCompoundTransform*(this: CompoundTransform, transformInfoInterface: TransformInfoInterface)

import org/allbinary/data/tree/dom/BasicUriResolver as BasicUriResolverModule
export BasicUriResolverModule
import org/allbinary/data/tree/dom/StoreUriResolver as StoreUriResolverModule
export StoreUriResolverModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import views/compound/objectConfig/CompoundContextTransformInfoObjectConfig as CompoundContextTransformInfoObjectConfigModule
export CompoundContextTransformInfoObjectConfigModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCompoundTransform(this: CompoundTransform) =
    this.logUtilOfCompoundTransform = LogUtil.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    discard

proc initCompoundTransform*(this: CompoundTransform, transformInfoInterface: TransformInfoInterface) =
        initAbTransformer(this, transformInfoInterface)
        this.initFieldsCompoundTransform()
        this.setURIResolver(URIResolver(JObject(newStoreUriResolver(this.getTransformInfoInterface(), BasicUriResolver(JObject(this.getURIResolver()))))))
        var objectConfig: CompoundContextTransformInfoObjectConfig = newCompoundContextTransformInfoObjectConfig(this.abeClientInformation, this.getTransformInfoInterface(), this.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc())
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfCompoundTransform.putF(jstr("\nObjectConfig: \n") & jstr(objectConfig.toString()), this, this.commonStrings.CONSTRUCTOR)
        var templateInputStream: InputStream = objectConfig.createInputStream()
        this.setInputStream(templateInputStream)

proc newCompoundTransform*(transformInfoInterface: TransformInfoInterface): CompoundTransform =
    result = jnewNamed(CompoundTransform(), "views.compound.CompoundTransform")
    initCompoundTransform(result, transformInfoInterface)

when declared(newCompoundTransformHook1):
    newCompoundTransformHook1 = proc (transformInfoInterface: TransformInfoInterface): AbTransformer = newCompoundTransform(transformInfoInterface)

