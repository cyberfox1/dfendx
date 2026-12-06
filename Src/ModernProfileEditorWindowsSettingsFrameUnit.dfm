object ModernProfileEditorWindowsSettingsFrame: TModernProfileEditorWindowsSettingsFrame
  Left = 0
  Top = 0
  Width = 621
  Height = 520
  TabOrder = 0
  DesignSize = (
    621
    520)
  object VersionLabel: TLabel
    Left = 24
    Top = 64
    Width = 66
    Height = 15
    Caption = 'VersionLabel'
  end
  object DepthLabel: TLabel
    Left = 24
    Top = 120
    Width = 60
    Height = 15
    Caption = 'DepthLabel'
  end
  object DesktopLabel: TLabel
    Left = 24
    Top = 176
    Width = 71
    Height = 15
    Caption = 'DesktopLabel'
  end
  object ShimsLabel: TLabel
    Left = 24
    Top = 232
    Width = 60
    Height = 15
    Caption = 'ShimsLabel'
  end
  object DLLsLabel: TLabel
    Left = 24
    Top = 288
    Width = 60
    Height = 15
    Caption = 'DLLsLabel'
  end
  object DLLsReplaceLabel: TLabel
    Left = 24
    Top = 344
    Width = 90
    Height = 15
    Caption = 'DLLsReplaceLabel'
  end
  object FontsLabel: TLabel
    Left = 24
    Top = 400
    Width = 60
    Height = 15
    Caption = 'FontsLabel'
  end
  object FontsDirLabel: TLabel
    Left = 153
    Top = 400
    Width = 115
    Height = 15
    Caption = 'FontsDirLabel'
  end
  object ActivateWindowsCheckBox: TCheckBox
    Left = 24
    Top = 24
    Width = 569
    Height = 17
    Anchors = [akLeft, akTop, akRight]
    Caption = 'ActivateWindowsCheckBox'
    TabOrder = 0
    OnClick = ActivateWindowsCheckBoxClick
  end
  object VersionComboBox: TComboBox
    Left = 24
    Top = 83
    Width = 121
    Height = 23
    Style = csDropDownList
    TabOrder = 1
  end
  object DepthComboBox: TComboBox
    Left = 24
    Top = 139
    Width = 121
    Height = 23
    Style = csDropDownList
    TabOrder = 2
  end
  object DesktopComboBox: TComboBox
    Left = 24
    Top = 195
    Width = 121
    Height = 23
    Style = csDropDownList
    TabOrder = 3
  end
  object ShimsComboBox: TComboBox
    Left = 24
    Top = 251
    Width = 121
    Height = 23
    Style = csDropDownList
    TabOrder = 4
  end
  object DLLsEdit: TEdit
    Left = 24
    Top = 307
    Width = 537
    Height = 23
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 5
    OnChange = DLLsEditChange
  end
  object DLLsBrowseButton: TBitBtn
    Left = 567
    Top = 306
    Width = 26
    Height = 25
    Anchors = [akTop, akRight]
    TabOrder = 6
    OnClick = DLLsBrowseButtonClick
  end
  object DLLsReplaceEdit: TEdit
    Left = 24
    Top = 363
    Width = 569
    Height = 23
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 7
  end
  object FontsComboBox: TComboBox
    Left = 24
    Top = 419
    Width = 121
    Height = 23
    Style = csDropDownList
    TabOrder = 8
    OnChange = FontsComboBoxChange
  end
  object FontsDirEdit: TEdit
    Left = 153
    Top = 419
    Width = 408
    Height = 23
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 9
  end
  object FontsBrowseButton: TBitBtn
    Left = 567
    Top = 418
    Width = 26
    Height = 25
    Anchors = [akTop, akRight]
    TabOrder = 10
    OnClick = FontsBrowseButtonClick
  end
end
