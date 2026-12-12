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
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    TransformInfoHttpFactory* = ref object of JObject

proc newTransformInfoHttpFactory*(): TransformInfoHttpFactory
proc initTransformInfoHttpFactory*(this: TransformInfoHttpFactory)
proc getInstance*(t: typedesc[TransformInfoHttpFactory], propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoInterface {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpContext as TransformInfoHttpContextModule
export TransformInfoHttpContextModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpStore as TransformInfoHttpStoreModule
export TransformInfoHttpStoreModule


proc initTransformInfoHttpFactory*(this: TransformInfoHttpFactory) =
        discard
        discard

proc newTransformInfoHttpFactory*(): TransformInfoHttpFactory =
    result = jnewNamed(TransformInfoHttpFactory(), "org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory")
    initTransformInfoHttpFactory(result)

proc getInstance*(t: typedesc[TransformInfoHttpFactory], propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoInterface {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            var weblisketSession: WeblisketSession = newWeblisketSession(propertiesHashMap, pageContext)
            if (not StringValidationUtil.getInstance().isEmpty(weblisketSession.getStoreName())):
                var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(weblisketSession.getStoreName())
                if (not jIsNil(storeFrontInterface)):
                    return TransformInfoInterface(JObject(newTransformInfoHttpStore(storeFrontInterface, propertiesHashMap, pageContext)))
                else:
                    raise newJException("Exception", jstr("No StoreFront with: ") & jstr(weblisketSession.getStoreName()))
            else:
                return TransformInfoInterface(JObject(newTransformInfoHttpContext(propertiesHashMap, pageContext)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                logUtil.put(commonStrings.EXCEPTION, "TransformInfoFactory", commonStrings.GET_INSTANCE, e)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoHttpFactory() {.used.} =
        discard TransformInfoHttpFactory.getInstance(default(HashMap), default(PageContext))


