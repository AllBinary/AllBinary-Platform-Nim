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
# package org.allbinary.graphics.j2me.dialog

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/graphics/j2me/dialog/NewWorkAreaJDialog as NewWorkAreaJDialogModule
export NewWorkAreaJDialogModule

type
    NewWorkAreaJDialog_Anon_init_1* = ref object of ActionListener
        jouter*: NewWorkAreaJDialog

proc newNewWorkAreaJDialog_Anon_init_1*(jouter: NewWorkAreaJDialog): NewWorkAreaJDialog_Anon_init_1
proc initNewWorkAreaJDialog_Anon_init_1*(this: NewWorkAreaJDialog_Anon_init_1, jouter: NewWorkAreaJDialog)
method actionPerformed*(this: NewWorkAreaJDialog_Anon_init_1, evt: ActionEvent)

import org/allbinary/graphics/j2me/dialog/NewWorkAreaJDialog as NewWorkAreaJDialogOuterModule


# Java field initializers run after the base initializer
proc initFieldsNewWorkAreaJDialog_Anon_init_1(this: NewWorkAreaJDialog_Anon_init_1) =
    
    discard

proc initNewWorkAreaJDialog_Anon_init_1*(this: NewWorkAreaJDialog_Anon_init_1, jouter: NewWorkAreaJDialog) =
        this.initFieldsNewWorkAreaJDialog_Anon_init_1()
        this.jouter = jouter

proc newNewWorkAreaJDialog_Anon_init_1*(jouter: NewWorkAreaJDialog): NewWorkAreaJDialog_Anon_init_1 =
    result = jnewNamed(NewWorkAreaJDialog_Anon_init_1(), "org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog_Anon_init_1")
    initNewWorkAreaJDialog_Anon_init_1(result, jouter)

method actionPerformed*(this: NewWorkAreaJDialog_Anon_init_1, evt: ActionEvent) =
        try:
            this.jouter.disposeNewDialog()
        except CatchableError as jcaught:
            discard

