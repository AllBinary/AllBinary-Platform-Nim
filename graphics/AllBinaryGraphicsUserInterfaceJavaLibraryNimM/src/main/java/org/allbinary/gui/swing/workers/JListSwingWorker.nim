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
# package org.allbinary.gui.swing.workers

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/gui/swing/workers/SwingWorker as SwingWorkerModule
export SwingWorkerModule
import org/allbinary/gui/swing/workers/JList as JListModule
export JListModule
import org/allbinary/gui/swing/workers/ListModel as ListModelModule
export ListModelModule

type
    JListSwingWorker* = ref object of SwingWorker
        jList*: JList
        listModel*: ListModel

proc newJListSwingWorker*(jList: JList, listModel: ListModel): JListSwingWorker
proc initJListSwingWorker*(this: JListSwingWorker, jList: JList, listModel: ListModel)
method doInBackground*(this: JListSwingWorker): JObject {.discardable.}
method done*(this: JListSwingWorker)
method getJList*(this: JListSwingWorker): JList {.discardable.}
method setJList*(this: JListSwingWorker, jList: JList)
method getListModel*(this: JListSwingWorker): ListModel {.discardable.}
method setListModel*(this: JListSwingWorker, listModel: ListModel)



# Java field initializers run after the base initializer
proc initFieldsJListSwingWorker(this: JListSwingWorker) =
    
    
    discard

proc initJListSwingWorker*(this: JListSwingWorker, jList: JList, listModel: ListModel) =
        when declared(initSwingWorker): initSwingWorker(this)
        this.initFieldsJListSwingWorker()
        this.setJList(jList)
        this.setListModel(listModel)

proc newJListSwingWorker*(jList: JList, listModel: ListModel): JListSwingWorker =
    result = jnewNamed(JListSwingWorker(), "org.allbinary.gui.swing.workers.JListSwingWorker")
    initJListSwingWorker(result, jList, listModel)

method doInBackground*(this: JListSwingWorker): JObject {.discardable.} =
        return nil

method done*(this: JListSwingWorker) =
        this.getJList().setModel(this.getListModel())

method getJList*(this: JListSwingWorker): JList {.discardable.} =
        return this.jList

method setJList*(this: JListSwingWorker, jList: JList) =
        this.jList = jList

method getListModel*(this: JListSwingWorker): ListModel {.discardable.} =
        return this.listModel

method setListModel*(this: JListSwingWorker, listModel: ListModel) =
        this.listModel = listModel

when declared(newJListSwingWorkerHook2):
    newJListSwingWorkerHook2 = proc (jList: JList, listModel: ListModel): SwingWorker = newJListSwingWorker(jList, listModel)

