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
var CpuInfo_PROCESSORFailed = false
proc PROCESSOR*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_PROCESSORSet:
        CpuInfo_PROCESSORSet = true
        try:
            CpuInfo_PROCESSORValue = newCpuInfo("processor")
        except JException:
            CpuInfo_PROCESSORFailed = true
            raise
    elif CpuInfo_PROCESSORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_PROCESSORValue

var CpuInfo_VENDORIDValue: CpuInfo
var CpuInfo_VENDORIDSet = false
var CpuInfo_VENDORIDFailed = false
proc VENDORID*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_VENDORIDSet:
        CpuInfo_VENDORIDSet = true
        try:
            CpuInfo_VENDORIDValue = newCpuInfo("vendor_id")
        except JException:
            CpuInfo_VENDORIDFailed = true
            raise
    elif CpuInfo_VENDORIDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_VENDORIDValue

var CpuInfo_CPUFAMILYValue: CpuInfo
var CpuInfo_CPUFAMILYSet = false
var CpuInfo_CPUFAMILYFailed = false
proc CPUFAMILY*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_CPUFAMILYSet:
        CpuInfo_CPUFAMILYSet = true
        try:
            CpuInfo_CPUFAMILYValue = newCpuInfo("cpu family")
        except JException:
            CpuInfo_CPUFAMILYFailed = true
            raise
    elif CpuInfo_CPUFAMILYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_CPUFAMILYValue

var CpuInfo_MODELValue: CpuInfo
var CpuInfo_MODELSet = false
var CpuInfo_MODELFailed = false
proc MODEL*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_MODELSet:
        CpuInfo_MODELSet = true
        try:
            CpuInfo_MODELValue = newCpuInfo("model")
        except JException:
            CpuInfo_MODELFailed = true
            raise
    elif CpuInfo_MODELFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_MODELValue

var CpuInfo_MODELNAMEValue: CpuInfo
var CpuInfo_MODELNAMESet = false
var CpuInfo_MODELNAMEFailed = false
proc MODELNAME*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_MODELNAMESet:
        CpuInfo_MODELNAMESet = true
        try:
            CpuInfo_MODELNAMEValue = newCpuInfo("model name")
        except JException:
            CpuInfo_MODELNAMEFailed = true
            raise
    elif CpuInfo_MODELNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_MODELNAMEValue

var CpuInfo_STEPPINGValue: CpuInfo
var CpuInfo_STEPPINGSet = false
var CpuInfo_STEPPINGFailed = false
proc STEPPING*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_STEPPINGSet:
        CpuInfo_STEPPINGSet = true
        try:
            CpuInfo_STEPPINGValue = newCpuInfo("stepping")
        except JException:
            CpuInfo_STEPPINGFailed = true
            raise
    elif CpuInfo_STEPPINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_STEPPINGValue

var CpuInfo_CPUMHZValue: CpuInfo
var CpuInfo_CPUMHZSet = false
var CpuInfo_CPUMHZFailed = false
proc CPUMHZ*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_CPUMHZSet:
        CpuInfo_CPUMHZSet = true
        try:
            CpuInfo_CPUMHZValue = newCpuInfo("cpu MHz")
        except JException:
            CpuInfo_CPUMHZFailed = true
            raise
    elif CpuInfo_CPUMHZFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_CPUMHZValue

var CpuInfo_CACHESIZEValue: CpuInfo
var CpuInfo_CACHESIZESet = false
var CpuInfo_CACHESIZEFailed = false
proc CACHESIZE*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_CACHESIZESet:
        CpuInfo_CACHESIZESet = true
        try:
            CpuInfo_CACHESIZEValue = newCpuInfo("cache size")
        except JException:
            CpuInfo_CACHESIZEFailed = true
            raise
    elif CpuInfo_CACHESIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_CACHESIZEValue

var CpuInfo_FDIVBUGValue: CpuInfo
var CpuInfo_FDIVBUGSet = false
var CpuInfo_FDIVBUGFailed = false
proc FDIVBUG*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_FDIVBUGSet:
        CpuInfo_FDIVBUGSet = true
        try:
            CpuInfo_FDIVBUGValue = newCpuInfo("fdiv_bug")
        except JException:
            CpuInfo_FDIVBUGFailed = true
            raise
    elif CpuInfo_FDIVBUGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_FDIVBUGValue

var CpuInfo_HLTBUGValue: CpuInfo
var CpuInfo_HLTBUGSet = false
var CpuInfo_HLTBUGFailed = false
proc HLTBUG*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_HLTBUGSet:
        CpuInfo_HLTBUGSet = true
        try:
            CpuInfo_HLTBUGValue = newCpuInfo("hlt_bug")
        except JException:
            CpuInfo_HLTBUGFailed = true
            raise
    elif CpuInfo_HLTBUGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_HLTBUGValue

var CpuInfo_F00FBUGValue: CpuInfo
var CpuInfo_F00FBUGSet = false
var CpuInfo_F00FBUGFailed = false
proc F00FBUG*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_F00FBUGSet:
        CpuInfo_F00FBUGSet = true
        try:
            CpuInfo_F00FBUGValue = newCpuInfo("f00f_bug")
        except JException:
            CpuInfo_F00FBUGFailed = true
            raise
    elif CpuInfo_F00FBUGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_F00FBUGValue

var CpuInfo_COMABUGValue: CpuInfo
var CpuInfo_COMABUGSet = false
var CpuInfo_COMABUGFailed = false
proc COMABUG*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_COMABUGSet:
        CpuInfo_COMABUGSet = true
        try:
            CpuInfo_COMABUGValue = newCpuInfo("coma_bug")
        except JException:
            CpuInfo_COMABUGFailed = true
            raise
    elif CpuInfo_COMABUGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_COMABUGValue

var CpuInfo_FPUValue: CpuInfo
var CpuInfo_FPUSet = false
var CpuInfo_FPUFailed = false
proc FPU*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_FPUSet:
        CpuInfo_FPUSet = true
        try:
            CpuInfo_FPUValue = newCpuInfo("fpu")
        except JException:
            CpuInfo_FPUFailed = true
            raise
    elif CpuInfo_FPUFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_FPUValue

var CpuInfo_FPUEXCEPTIONValue: CpuInfo
var CpuInfo_FPUEXCEPTIONSet = false
var CpuInfo_FPUEXCEPTIONFailed = false
proc FPUEXCEPTION*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_FPUEXCEPTIONSet:
        CpuInfo_FPUEXCEPTIONSet = true
        try:
            CpuInfo_FPUEXCEPTIONValue = newCpuInfo("fpu_exception")
        except JException:
            CpuInfo_FPUEXCEPTIONFailed = true
            raise
    elif CpuInfo_FPUEXCEPTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_FPUEXCEPTIONValue

var CpuInfo_CPUIDLEVELValue: CpuInfo
var CpuInfo_CPUIDLEVELSet = false
var CpuInfo_CPUIDLEVELFailed = false
proc CPUIDLEVEL*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_CPUIDLEVELSet:
        CpuInfo_CPUIDLEVELSet = true
        try:
            CpuInfo_CPUIDLEVELValue = newCpuInfo("cache size")
        except JException:
            CpuInfo_CPUIDLEVELFailed = true
            raise
    elif CpuInfo_CPUIDLEVELFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_CPUIDLEVELValue

var CpuInfo_WPValue: CpuInfo
var CpuInfo_WPSet = false
var CpuInfo_WPFailed = false
proc WP*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_WPSet:
        CpuInfo_WPSet = true
        try:
            CpuInfo_WPValue = newCpuInfo("yes")
        except JException:
            CpuInfo_WPFailed = true
            raise
    elif CpuInfo_WPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_WPValue

var CpuInfo_FLAGSValue: CpuInfo
var CpuInfo_FLAGSSet = false
var CpuInfo_FLAGSFailed = false
proc FLAGS*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_FLAGSSet:
        CpuInfo_FLAGSSet = true
        try:
            CpuInfo_FLAGSValue = newCpuInfo("flags")
        except JException:
            CpuInfo_FLAGSFailed = true
            raise
    elif CpuInfo_FLAGSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_FLAGSValue

var CpuInfo_BOGOMIPSValue: CpuInfo
var CpuInfo_BOGOMIPSSet = false
var CpuInfo_BOGOMIPSFailed = false
proc BOGOMIPS*(t: typedesc[CpuInfo]): CpuInfo =
    if not CpuInfo_BOGOMIPSSet:
        CpuInfo_BOGOMIPSSet = true
        try:
            CpuInfo_BOGOMIPSValue = newCpuInfo("bogomips")
        except JException:
            CpuInfo_BOGOMIPSFailed = true
            raise
    elif CpuInfo_BOGOMIPSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CpuInfo")
    CpuInfo_BOGOMIPSValue


# Java field initializers run after the base initializer
proc initFieldsCpuInfo(this: CpuInfo) =
    
    discard

proc initCpuInfo*(this: CpuInfo, name: string) =
        this.initFieldsCpuInfo()
        this.name = name

proc newCpuInfo*(name: string): CpuInfo =
    result = jnewNamed(CpuInfo(), "org.allbinary.logic.system.hardware.components.linux.CpuInfo")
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


when defined(jClinits):
    proc jclinitCpuInfo*() =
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


