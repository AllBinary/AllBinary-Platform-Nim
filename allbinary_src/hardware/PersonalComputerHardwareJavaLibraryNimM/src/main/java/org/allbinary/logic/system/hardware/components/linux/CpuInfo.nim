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
# package org.allbinary.logic.system.hardware.components.linux

{.warning[UnusedImport]: off.}
import allbinary_java

type
    CpuInfo* = ref object of JObject
        name*: string

proc newCpuInfo*(name: string): CpuInfo
proc initCpuInfo*(this: CpuInfo, name: string)
method toString*(this: CpuInfo): string {.discardable.}


var CpuInfo_PROCESSORValue: CpuInfo
var CpuInfo_PROCESSORSet = false
proc PROCESSOR*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_PROCESSORSet:
        CpuInfo_PROCESSORSet = true
        CpuInfo_PROCESSORValue = newCpuInfo("processor")
    CpuInfo_PROCESSORValue

var CpuInfo_VENDORIDValue: CpuInfo
var CpuInfo_VENDORIDSet = false
proc VENDORID*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_VENDORIDSet:
        CpuInfo_VENDORIDSet = true
        CpuInfo_VENDORIDValue = newCpuInfo("vendor_id")
    CpuInfo_VENDORIDValue

var CpuInfo_CPUFAMILYValue: CpuInfo
var CpuInfo_CPUFAMILYSet = false
proc CPUFAMILY*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_CPUFAMILYSet:
        CpuInfo_CPUFAMILYSet = true
        CpuInfo_CPUFAMILYValue = newCpuInfo("cpu family")
    CpuInfo_CPUFAMILYValue

var CpuInfo_MODELValue: CpuInfo
var CpuInfo_MODELSet = false
proc MODEL*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_MODELSet:
        CpuInfo_MODELSet = true
        CpuInfo_MODELValue = newCpuInfo("model")
    CpuInfo_MODELValue

var CpuInfo_MODELNAMEValue: CpuInfo
var CpuInfo_MODELNAMESet = false
proc MODELNAME*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_MODELNAMESet:
        CpuInfo_MODELNAMESet = true
        CpuInfo_MODELNAMEValue = newCpuInfo("model name")
    CpuInfo_MODELNAMEValue

var CpuInfo_STEPPINGValue: CpuInfo
var CpuInfo_STEPPINGSet = false
proc STEPPING*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_STEPPINGSet:
        CpuInfo_STEPPINGSet = true
        CpuInfo_STEPPINGValue = newCpuInfo("stepping")
    CpuInfo_STEPPINGValue

var CpuInfo_CPUMHZValue: CpuInfo
var CpuInfo_CPUMHZSet = false
proc CPUMHZ*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_CPUMHZSet:
        CpuInfo_CPUMHZSet = true
        CpuInfo_CPUMHZValue = newCpuInfo("cpu MHz")
    CpuInfo_CPUMHZValue

var CpuInfo_CACHESIZEValue: CpuInfo
var CpuInfo_CACHESIZESet = false
proc CACHESIZE*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_CACHESIZESet:
        CpuInfo_CACHESIZESet = true
        CpuInfo_CACHESIZEValue = newCpuInfo("cache size")
    CpuInfo_CACHESIZEValue

var CpuInfo_FDIVBUGValue: CpuInfo
var CpuInfo_FDIVBUGSet = false
proc FDIVBUG*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_FDIVBUGSet:
        CpuInfo_FDIVBUGSet = true
        CpuInfo_FDIVBUGValue = newCpuInfo("fdiv_bug")
    CpuInfo_FDIVBUGValue

var CpuInfo_HLTBUGValue: CpuInfo
var CpuInfo_HLTBUGSet = false
proc HLTBUG*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_HLTBUGSet:
        CpuInfo_HLTBUGSet = true
        CpuInfo_HLTBUGValue = newCpuInfo("hlt_bug")
    CpuInfo_HLTBUGValue

var CpuInfo_F00FBUGValue: CpuInfo
var CpuInfo_F00FBUGSet = false
proc F00FBUG*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_F00FBUGSet:
        CpuInfo_F00FBUGSet = true
        CpuInfo_F00FBUGValue = newCpuInfo("f00f_bug")
    CpuInfo_F00FBUGValue

var CpuInfo_COMABUGValue: CpuInfo
var CpuInfo_COMABUGSet = false
proc COMABUG*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_COMABUGSet:
        CpuInfo_COMABUGSet = true
        CpuInfo_COMABUGValue = newCpuInfo("coma_bug")
    CpuInfo_COMABUGValue

var CpuInfo_FPUValue: CpuInfo
var CpuInfo_FPUSet = false
proc FPU*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_FPUSet:
        CpuInfo_FPUSet = true
        CpuInfo_FPUValue = newCpuInfo("fpu")
    CpuInfo_FPUValue

var CpuInfo_FPUEXCEPTIONValue: CpuInfo
var CpuInfo_FPUEXCEPTIONSet = false
proc FPUEXCEPTION*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_FPUEXCEPTIONSet:
        CpuInfo_FPUEXCEPTIONSet = true
        CpuInfo_FPUEXCEPTIONValue = newCpuInfo("fpu_exception")
    CpuInfo_FPUEXCEPTIONValue

var CpuInfo_CPUIDLEVELValue: CpuInfo
var CpuInfo_CPUIDLEVELSet = false
proc CPUIDLEVEL*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_CPUIDLEVELSet:
        CpuInfo_CPUIDLEVELSet = true
        CpuInfo_CPUIDLEVELValue = newCpuInfo("cache size")
    CpuInfo_CPUIDLEVELValue

var CpuInfo_WPValue: CpuInfo
var CpuInfo_WPSet = false
proc WP*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_WPSet:
        CpuInfo_WPSet = true
        CpuInfo_WPValue = newCpuInfo("yes")
    CpuInfo_WPValue

var CpuInfo_FLAGSValue: CpuInfo
var CpuInfo_FLAGSSet = false
proc FLAGS*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_FLAGSSet:
        CpuInfo_FLAGSSet = true
        CpuInfo_FLAGSValue = newCpuInfo("flags")
    CpuInfo_FLAGSValue

var CpuInfo_BOGOMIPSValue: CpuInfo
var CpuInfo_BOGOMIPSSet = false
proc BOGOMIPS*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_BOGOMIPSSet:
        CpuInfo_BOGOMIPSSet = true
        CpuInfo_BOGOMIPSValue = newCpuInfo("bogomips")
    CpuInfo_BOGOMIPSValue


# Java field initializers run after the base initializer
proc initFieldsCpuInfo(this: CpuInfo) =
    
    discard

proc initCpuInfo*(this: CpuInfo, name: string) =
        this.initFieldsCpuInfo()
        this.name = name

proc newCpuInfo*(name: string): CpuInfo =
    result = CpuInfo()
    initCpuInfo(result, name)

method toString*(this: CpuInfo): string {.discardable.} =
        return this.name

when defined(jStaticCheck):
    proc jStaticCheckCpuInfo() {.used.} =
        discard CpuInfo.PROCESSOR
        discard CpuInfo.VENDORID
        discard CpuInfo.CPUFAMILY
        discard CpuInfo.MODEL
        discard CpuInfo.MODELNAME
        discard CpuInfo.STEPPING
        discard CpuInfo.CPUMHZ
        discard CpuInfo.CACHESIZE
        discard CpuInfo.FDIVBUG
        discard CpuInfo.HLTBUG
        discard CpuInfo.F00FBUG
        discard CpuInfo.COMABUG
        discard CpuInfo.FPU
        discard CpuInfo.FPUEXCEPTION
        discard CpuInfo.CPUIDLEVEL
        discard CpuInfo.WP
        discard CpuInfo.FLAGS
        discard CpuInfo.BOGOMIPS


