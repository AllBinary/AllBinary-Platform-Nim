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
import org/allbinary/graphics/opengles/shader/ShaderManager as ShaderManagerModule
export ShaderManagerModule

type
    LoadedShaderManager* = ref object of JObject

proc newLoadedShaderManager*(): LoadedShaderManager
proc getInstance*(t: typedesc[LoadedShaderManager]): ShaderManager {.discardable.}


var LoadedShaderManager_instanceValue: ShaderManager
var LoadedShaderManager_instanceSet = false
proc instance*(t: typedesc[LoadedShaderManager]): ShaderManager =
    if not LoadedShaderManager_instanceSet:
        LoadedShaderManager_instanceSet = true
        LoadedShaderManager_instanceValue = newShaderManager(-1, -1)
    LoadedShaderManager_instanceValue


proc initLoadedShaderManager*(this: LoadedShaderManager) =
    discard

proc newLoadedShaderManager*(): LoadedShaderManager =
    result = LoadedShaderManager()
    initLoadedShaderManager(result)

proc getInstance*(t: typedesc[LoadedShaderManager]): ShaderManager {.discardable.} =
        return LoadedShaderManager.instance

when defined(jStaticCheck):
    proc jStaticCheckLoadedShaderManager() {.used.} =
        discard LoadedShaderManager.getInstance()
        discard LoadedShaderManager.instance


