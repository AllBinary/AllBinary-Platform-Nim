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
# package org.allbinary.logic.visual.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    TransformInfoHttpComposite* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        transformInfoInterface*: TransformInfoHttpInterface

proc newTransformInfoHttpComposite*(transformInfoInterface: TransformInfoInterface): TransformInfoHttpComposite
proc initTransformInfoHttpComposite*(this: TransformInfoHttpComposite, transformInfoInterface: TransformInfoInterface)
method getTransformInfoInterface*(this: TransformInfoHttpComposite): TransformInfoInterface {.base, discardable.}
method getWeblisketSession*(this: TransformInfoHttpComposite): WeblisketSession {.base, discardable.}
method getPageContext*(this: TransformInfoHttpComposite): PageContext {.base, discardable.}
method getPropertiesHashMap*(this: TransformInfoHttpComposite): HashMap {.base, discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfoHttpComposite(this: TransformInfoHttpComposite) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initTransformInfoHttpComposite*(this: TransformInfoHttpComposite, transformInfoInterface: TransformInfoInterface) =
        this.initFieldsTransformInfoHttpComposite()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("View Name: ") & jstr(transformInfoInterface.getName()), this, this.commonStrings.CONSTRUCTOR)
        this.transformInfoInterface = TransformInfoHttpInterface(JObject(transformInfoInterface))

proc newTransformInfoHttpComposite*(transformInfoInterface: TransformInfoInterface): TransformInfoHttpComposite =
    result = jnewNamed(TransformInfoHttpComposite(), "org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite")
    initTransformInfoHttpComposite(result, transformInfoInterface)

method getTransformInfoInterface*(this: TransformInfoHttpComposite): TransformInfoInterface {.base, discardable.} =
        return this.transformInfoInterface

method getWeblisketSession*(this: TransformInfoHttpComposite): WeblisketSession {.base, discardable.} =
        return newWeblisketSession(this.getPropertiesHashMap(), this.getPageContext())

method getPageContext*(this: TransformInfoHttpComposite): PageContext {.base, discardable.} =
        return this.transformInfoInterface.getPageContext()

method getPropertiesHashMap*(this: TransformInfoHttpComposite): HashMap {.base, discardable.} =
        return this.transformInfoInterface.getPropertiesHashMap()

