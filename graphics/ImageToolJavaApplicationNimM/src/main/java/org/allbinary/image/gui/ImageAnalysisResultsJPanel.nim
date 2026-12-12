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
# package org.allbinary.image.gui

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/lang/Short as ShortModule
export ShortModule
import java/lang/Float as FloatModule
export FloatModule
import org/allbinary/media/image/analysis/ImageAnalysisResults as ImageAnalysisResultsModule
export ImageAnalysisResultsModule

type
    ImageAnalysisResultsJPanel* = ref object of JPanel
        avgBlueJTextField*: JTextField
        avgGreenJTextField*: JTextField
        avgRedJTextField*: JTextField
        jComboBox1*: JComboBox
        jLabel1*: JLabel
        jLabel10*: JLabel
        jLabel11*: JLabel
        jLabel12*: JLabel
        jLabel13*: JLabel
        jLabel2*: JLabel
        jLabel3*: JLabel
        jLabel4*: JLabel
        jLabel5*: JLabel
        jLabel6*: JLabel
        jLabel7*: JLabel
        jLabel8*: JLabel
        jLabel9*: JLabel
        matchingPixelsJTextField*: JTextField
        maxBlueJTextField*: JTextField
        maxGreenJTextField*: JTextField
        maxRedJTextField*: JTextField
        minBlueJTextField*: JTextField
        minGreenJTextField*: JTextField
        minRedJTextField*: JTextField
        percentMatchingJTextField*: JTextField
        totalPixelsJTextField*: JTextField

proc newImageAnalysisResultsJPanel*(imageAnalysisResultsArray: JArray[ImageAnalysisResults]): ImageAnalysisResultsJPanel
proc initImageAnalysisResultsJPanel*(this: ImageAnalysisResultsJPanel, imageAnalysisResultsArray: JArray[ImageAnalysisResults])
method initComponents*(this: ImageAnalysisResultsJPanel)
method updateImageColorRangeResults*(this: ImageAnalysisResultsJPanel, imageAnalysisResults: ImageAnalysisResults)

import org/allbinary/media/image/analysis/ImageColorRangeResults as ImageColorRangeResultsModule
export ImageColorRangeResultsModule
import org/allbinary/media/image/analysis/ImageColorResults as ImageColorResultsModule
export ImageColorResultsModule
import org/allbinary/string/CommonPhoneStrings as CommonPhoneStringsModule
export CommonPhoneStringsModule


# Java field initializers run after the base initializer
proc initFieldsImageAnalysisResultsJPanel(this: ImageAnalysisResultsJPanel) =
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    discard

proc initImageAnalysisResultsJPanel*(this: ImageAnalysisResultsJPanel, imageAnalysisResultsArray: JArray[ImageAnalysisResults]) =
        when declared(initJPanel): initJPanel(this)
        this.initFieldsImageAnalysisResultsJPanel()
        this.initComponents()
        let imageAnalysisResults: ImageAnalysisResults = imageAnalysisResultsArray[0]
        this.updateImageColorRangeResults(imageAnalysisResults)

proc newImageAnalysisResultsJPanel*(imageAnalysisResultsArray: JArray[ImageAnalysisResults]): ImageAnalysisResultsJPanel =
    result = jnewNamed(ImageAnalysisResultsJPanel(), "org.allbinary.image.gui.ImageAnalysisResultsJPanel")
    initImageAnalysisResultsJPanel(result, imageAnalysisResultsArray)

method initComponents*(this: ImageAnalysisResultsJPanel) =
        this.jLabel1 = newJLabel()
        this.jLabel2 = newJLabel()
        this.jLabel3 = newJLabel()
        this.percentMatchingJTextField = newJTextField()
        this.totalPixelsJTextField = newJTextField()
        this.matchingPixelsJTextField = newJTextField()
        this.jComboBox1 = newJComboBox()
        this.jLabel4 = newJLabel()
        this.jLabel5 = newJLabel()
        this.jLabel6 = newJLabel()
        this.jLabel7 = newJLabel()
        this.avgRedJTextField = newJTextField()
        this.avgGreenJTextField = newJTextField()
        this.avgBlueJTextField = newJTextField()
        this.minGreenJTextField = newJTextField()
        this.jLabel8 = newJLabel()
        this.jLabel9 = newJLabel()
        this.jLabel10 = newJLabel()
        this.minRedJTextField = newJTextField()
        this.minBlueJTextField = newJTextField()
        this.jLabel11 = newJLabel()
        this.jLabel12 = newJLabel()
        this.jLabel13 = newJLabel()
        this.maxRedJTextField = newJTextField()
        this.maxGreenJTextField = newJTextField()
        this.maxBlueJTextField = newJTextField()
        this.jLabel1.setText("Matching Pixels:")
        this.jLabel2.setText("Total Pixels:")
        this.jLabel3.setText("Percent Matching:")
        this.percentMatchingJTextField.setEditable(false)
        this.totalPixelsJTextField.setEditable(false)
        this.matchingPixelsJTextField.setEditable(false)
        this.jComboBox1.setModel(newDefaultComboBoxModel(newJArrayFrom[string]([CommonPhoneStrings.getInstance().ONE])))
        this.jComboBox1.setEnabled(false)
        this.jLabel4.setText("Image:")
        this.jLabel5.setText("Average Red:")
        this.jLabel6.setText("Average Green:")
        this.jLabel7.setText("Average Blue:")
        this.avgRedJTextField.setEditable(false)
        this.avgGreenJTextField.setEditable(false)
        this.avgBlueJTextField.setEditable(false)
        this.minGreenJTextField.setEditable(false)
        this.jLabel8.setText("Min Red:")
        this.jLabel9.setText("Min Green:")
        this.jLabel10.setText("Min Blue:")
        this.minRedJTextField.setEditable(false)
        this.minBlueJTextField.setEditable(false)
        this.jLabel11.setText("Max Red:")
        this.jLabel12.setText("Max Green:")
        this.jLabel13.setText("Max Blue:")
        this.maxRedJTextField.setEditable(false)
        this.maxGreenJTextField.setEditable(false)
        this.maxBlueJTextField.setEditable(false)
        var layout: GroupLayout = newGroupLayout(this)
        this.setLayout(layout)
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel3).addComponent(this.jLabel2).addComponent(this.jLabel1).addComponent(this.jLabel5).addComponent(this.jLabel6).addComponent(this.jLabel7).addComponent(this.jLabel4)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jComboBox1, GroupLayout.PREFERRED_SIZE, 81, GroupLayout.PREFERRED_SIZE).addComponent(this.avgBlueJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent(this.avgGreenJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent(this.avgRedJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent(this.totalPixelsJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent(this.percentMatchingJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent(this.matchingPixelsJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel12).addComponent(this.jLabel13).addComponent(this.jLabel8).addComponent(this.jLabel9).addComponent(this.jLabel10).addComponent(this.jLabel11)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.minRedJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(this.maxGreenJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(this.minGreenJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(this.minBlueJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(this.maxRedJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(this.maxBlueJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)).addContainerGap(18, Short.MAX_VALUE)))
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel4).addComponent(this.jComboBox1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.matchingPixelsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel8).addComponent(this.minRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel2).addComponent(this.totalPixelsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel9).addComponent(this.minGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel3).addComponent(this.percentMatchingJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel10).addComponent(this.minBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel5).addComponent(this.avgRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel11).addComponent(this.maxRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel6).addComponent(this.avgGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.maxGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel12)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel7).addComponent(this.avgBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel13).addComponent(this.maxBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))))

method updateImageColorRangeResults*(this: ImageAnalysisResultsJPanel, imageAnalysisResults: ImageAnalysisResults) =
        let imageColorRangeResults: ImageColorRangeResults = imageAnalysisResults.getImageColorRangeResults()
        this.matchingPixelsJTextField.setText(imageColorRangeResults.getMatchingPixelsChecked().toString())
        this.totalPixelsJTextField.setText(imageColorRangeResults.getTotalPixelsChecked().toString())
        this.percentMatchingJTextField.setText(imageColorRangeResults.getPercent().toString())
        var imageColorResults: ImageColorResults = imageAnalysisResults.getImageColorResults()
        this.avgRedJTextField.setText(imageColorResults.getColorAverage().getAvgRed().toString())
        this.avgGreenJTextField.setText(imageColorResults.getColorAverage().getAvgGreen().toString())
        this.avgBlueJTextField.setText(imageColorResults.getColorAverage().getAvgBlue().toString())
        this.minRedJTextField.setText(imageColorResults.getColorRange().getMinRed().toString())
        this.minGreenJTextField.setText(imageColorResults.getColorRange().getMinGreen().toString())
        this.minBlueJTextField.setText(imageColorResults.getColorRange().getMinBlue().toString())
        this.maxRedJTextField.setText(imageColorResults.getColorRange().getMaxRed().toString())
        this.maxGreenJTextField.setText(imageColorResults.getColorRange().getMaxGreen().toString())
        this.maxBlueJTextField.setText(imageColorResults.getColorRange().getMaxBlue().toString())

when declared(newImageAnalysisResultsJPanelHook1):
    newImageAnalysisResultsJPanelHook1 = proc (imageAnalysisResultsArray: JArray[ImageAnalysisResults]): JPanel = newImageAnalysisResultsJPanel(imageAnalysisResultsArray)

