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
# package org.allbinary.logic.control.workflow

{.warning[UnusedImport]: off.}
import allbinary_java

type
    WorkFlowData* = ref object of JObject
        WORKFLOWS*: string
        WORKFLOW*: string
        NAME*: string
        DATA*: string

proc newWorkFlowData*(): WorkFlowData
proc initWorkFlowData*(this: WorkFlowData)
proc getInstance*(t: typedesc[WorkFlowData]): WorkFlowData {.discardable.}


var WorkFlowData_instanceValue: WorkFlowData
var WorkFlowData_instanceSet = false
var WorkFlowData_instanceFailed = false
proc instance*(t: typedesc[WorkFlowData]): WorkFlowData =
    if not WorkFlowData_instanceSet:
        WorkFlowData_instanceSet = true
        try:
            WorkFlowData_instanceValue = newWorkFlowData()
        except JException:
            WorkFlowData_instanceFailed = true
            raise
    elif WorkFlowData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WorkFlowData")
    WorkFlowData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsWorkFlowData(this: WorkFlowData) =
    this.WORKFLOWS = "WORKFLOWS"
    this.WORKFLOW = "WORKFLOW"
    this.NAME = "WORKFLOW_NAME"
    this.DATA = "WORKFLOW_DATA"
    discard

proc getInstance*(t: typedesc[WorkFlowData]): WorkFlowData {.discardable.} =
        return WorkFlowData.instance

proc initWorkFlowData*(this: WorkFlowData) =
        this.initFieldsWorkFlowData()
        discard

proc newWorkFlowData*(): WorkFlowData =
    result = jnewNamed(WorkFlowData(), "org.allbinary.logic.control.workflow.WorkFlowData")
    initWorkFlowData(result)

when defined(jStaticCheck):
    proc jStaticCheckWorkFlowData() {.used.} =
        discard WorkFlowData.getInstance()
        discard WorkFlowData.instance


when defined(jClinits):
    proc jclinitWorkFlowData*() =
        discard WorkFlowData.instance


