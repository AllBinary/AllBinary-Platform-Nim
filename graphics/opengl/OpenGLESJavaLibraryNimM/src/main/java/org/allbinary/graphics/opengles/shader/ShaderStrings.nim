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
# package org.allbinary.graphics.opengles.shader

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ShaderStrings* = ref object of JObject
        NO_PROGRAM_HANDLE*: string
        UNIFORM_BLOCK_HANDLE*: string
        UNIFORM_HANDLE*: string
        UNIFORM_ATTRIBUTE_HANDLE*: string

proc newShaderStrings*(): ShaderStrings
proc getInstance*(t: typedesc[ShaderStrings]): ShaderStrings {.discardable.}


var ShaderStrings_instanceValue: ShaderStrings
var ShaderStrings_instanceSet = false
var ShaderStrings_instanceFailed = false
proc instance*(t: typedesc[ShaderStrings]): ShaderStrings =
    if not ShaderStrings_instanceSet:
        ShaderStrings_instanceSet = true
        try:
            ShaderStrings_instanceValue = newShaderStrings()
        except JException:
            ShaderStrings_instanceFailed = true
            raise
    elif ShaderStrings_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShaderStrings")
    ShaderStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsShaderStrings(this: ShaderStrings) =
    this.NO_PROGRAM_HANDLE = "No program handle"
    this.UNIFORM_BLOCK_HANDLE = "Uniform Block Handle: "
    this.UNIFORM_HANDLE = "Uniform Handle: "
    this.UNIFORM_ATTRIBUTE_HANDLE = "Uniform Attribute Handle: "
    discard

proc initShaderStrings*(this: ShaderStrings) =
    this.initFieldsShaderStrings()

proc newShaderStrings*(): ShaderStrings =
    result = jnewNamed(ShaderStrings(), "org.allbinary.graphics.opengles.shader.ShaderStrings")
    initShaderStrings(result)

proc getInstance*(t: typedesc[ShaderStrings]): ShaderStrings {.discardable.} =
        return ShaderStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckShaderStrings() {.used.} =
        discard ShaderStrings.getInstance()
        discard ShaderStrings.instance


when defined(jClinits):
    proc jclinitShaderStrings*() =
        discard ShaderStrings.instance


