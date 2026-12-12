#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/opengles/shader/ShaderComposite as ShaderCompositeModule
export ShaderCompositeModule

type
    OpenGLVersionValidator* = ref object of JObject
        EGL_CONTEXT_CLIENT_VERSION_VALUE*: int32

proc newOpenGLVersionValidator*(): OpenGLVersionValidator
proc getInstance*(t: typedesc[OpenGLVersionValidator]): OpenGLVersionValidator {.discardable.}
method isGL31OrHigher*(this: OpenGLVersionValidator): bool {.base, discardable.}
method isAvailable*(this: OpenGLVersionValidator, glVersionRequired: string): bool {.base, discardable.}
method setShaderComposite*(this: OpenGLVersionValidator, shaderComposite: ShaderComposite, anyType: JObject) {.base.}


var OpenGLVersionValidator_instanceValue: OpenGLVersionValidator
var OpenGLVersionValidator_instanceSet = false
var OpenGLVersionValidator_instanceFailed = false
proc instance*(t: typedesc[OpenGLVersionValidator]): OpenGLVersionValidator =
    if not OpenGLVersionValidator_instanceSet:
        OpenGLVersionValidator_instanceSet = true
        try:
            OpenGLVersionValidator_instanceValue = newOpenGLVersionValidator()
        except JException:
            OpenGLVersionValidator_instanceFailed = true
            raise
    elif OpenGLVersionValidator_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLVersionValidator")
    OpenGLVersionValidator_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOpenGLVersionValidator(this: OpenGLVersionValidator) =
    this.EGL_CONTEXT_CLIENT_VERSION_VALUE = -1
    discard

proc initOpenGLVersionValidator*(this: OpenGLVersionValidator) =
    this.initFieldsOpenGLVersionValidator()

proc newOpenGLVersionValidator*(): OpenGLVersionValidator =
    result = jnewNamed(OpenGLVersionValidator(), "org.allbinary.graphics.opengles.OpenGLVersionValidator")
    initOpenGLVersionValidator(result)

proc getInstance*(t: typedesc[OpenGLVersionValidator]): OpenGLVersionValidator {.discardable.} =
        return OpenGLVersionValidator.instance

method isGL31OrHigher*(this: OpenGLVersionValidator): bool {.base, discardable.} =
        return false

method isAvailable*(this: OpenGLVersionValidator, glVersionRequired: string): bool {.base, discardable.} =
        return false

method setShaderComposite*(this: OpenGLVersionValidator, shaderComposite: ShaderComposite, anyType: JObject) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckOpenGLVersionValidator() {.used.} =
        discard OpenGLVersionValidator.getInstance()
        discard OpenGLVersionValidator.instance


when defined(jClinits):
    proc jclinitOpenGLVersionValidator*() =
        discard OpenGLVersionValidator.instance


