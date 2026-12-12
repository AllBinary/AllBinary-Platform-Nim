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
import org/allbinary/logic/visual/transform/info/TransformInfo as TransformInfoModule
export TransformInfoModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    CustomTransformInfo* = ref object of TransformInfo

converter jAsTransformInfoInterface*(value: CustomTransformInfo): TransformInfoInterface = cast[TransformInfoInterface](value)
converter jAsTableMappingInterface*(value: CustomTransformInfo): TableMappingInterface = cast[TableMappingInterface](value)
proc newCustomTransformInfo*(outputTypeName: string, inputOutputTypeName: string, inputOutputTypeFile: string, name: string, objectFileName: string, objectConfigFileName: string, templateFileName: string, dataFileName: string): CustomTransformInfo
proc initCustomTransformInfo*(this: CustomTransformInfo, outputTypeName: string, inputOutputTypeName: string, inputOutputTypeFile: string, name: string, objectFileName: string, objectConfigFileName: string, templateFileName: string, dataFileName: string)



proc initCustomTransformInfo*(this: CustomTransformInfo, outputTypeName: string, inputOutputTypeName: string, inputOutputTypeFile: string, name: string, objectFileName: string, objectConfigFileName: string, templateFileName: string, dataFileName: string) =
        initTransformInfo(this)
        discard
        discard

proc newCustomTransformInfo*(outputTypeName: string, inputOutputTypeName: string, inputOutputTypeFile: string, name: string, objectFileName: string, objectConfigFileName: string, templateFileName: string, dataFileName: string): CustomTransformInfo =
    result = jnewNamed(CustomTransformInfo(), "org.allbinary.logic.visual.transform.info.CustomTransformInfo")
    initCustomTransformInfo(result, outputTypeName, inputOutputTypeName, inputOutputTypeFile, name, objectFileName, objectConfigFileName, templateFileName, dataFileName)

when declared(newCustomTransformInfoHook8):
    newCustomTransformInfoHook8 = proc (outputTypeName: string, inputOutputTypeName: string, inputOutputTypeFile: string, name: string, objectFileName: string, objectConfigFileName: string, templateFileName: string, dataFileName: string): TransformInfo = newCustomTransformInfo(outputTypeName, inputOutputTypeName, inputOutputTypeFile, name, objectFileName, objectConfigFileName, templateFileName, dataFileName)

