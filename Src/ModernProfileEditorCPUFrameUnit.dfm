object ModernProfileEditorCPUFrame: TModernProfileEditorCPUFrame
  Left = 0
  Top = 0
  Width = 601
  Height = 615
  TabOrder = 0
  DesignSize = (
    601
    615)
  object CyclesInfoLabel: TLabel
    Left = 32
    Top = 495
    Width = 513
    Height = 97
    Anchors = [akLeft, akTop, akRight]
    AutoSize = False
    Caption = 'CyclesInfoLabel'
    WordWrap = True
  end
  object CPUTypeLabel: TLabel
    Left = 312
    Top = 24
    Width = 76
    Height = 15
    Caption = 'CPUTypeLabel'
  end
  object InfoLabel: TLabel
    Left = 312
    Top = 72
    Width = 233
    Height = 259
    Anchors = [akLeft, akTop, akRight]
    AutoSize = False
    Caption = 'InfoLabel'
    WordWrap = True
  end
  object CPUCoreRadioGroup: TRadioGroup
    Left = 24
    Top = 24
    Width = 273
    Height = 137
    Caption = 'CPUCoreRadioGroup'
    TabOrder = 0
  end
  object CPUCyclesGroupBox: TGroupBox
    Left = 24
    Top = 176
    Width = 273
    Height = 303
    Caption = 'CPUCyclesGroupBox'
    TabOrder = 2
    object CyclesModeLabel: TLabel
      Left = 16
      Top = 27
      Width = 93
      Height = 15
      Caption = 'CyclesModeLabel'
    end
    object CyclesUpLabel: TLabel
      Left = 16
      Top = 177
      Width = 77
      Height = 15
      Caption = 'CyclesUpLabel'
    end
    object CyclesDownLabel: TLabel
      Left = 16
      Top = 236
      Width = 93
      Height = 15
      Caption = 'CyclesDownLabel'
    end
    object CyclesModeComboBox: TComboBox
      Left = 112
      Top = 24
      Width = 145
      Height = 23
      Style = csDropDownList
      TabOrder = 0
      OnChange = CyclesModeComboBoxChange
    end
    object CyclesAutoRadioButton: TRadioButton
      Left = 16
      Top = 64
      Width = 77
      Height = 17
      Caption = 'Auto'
      TabOrder = 1
      OnClick = CPUCyclesChange
    end
    object CyclesMaxRadioButton: TRadioButton
      Left = 16
      Top = 100
      Width = 77
      Height = 17
      Caption = 'Max'
      TabOrder = 2
      OnClick = CPUCyclesChange
    end
    object CyclesValueRadioButton: TRadioButton
      Left = 16
      Top = 136
      Width = 77
      Height = 17
      Caption = 'Value'
      TabOrder = 4
      OnClick = CPUCyclesChange
    end
    object CyclesComboBox: TComboBox
      Left = 112
      Top = 132
      Width = 104
      Height = 23
      TabOrder = 5
    end
    object CyclesMaxLimitCheckBox: TCheckBox
      Left = 112
      Top = 101
      Width = 97
      Height = 17
      Caption = 'Limit value'
      TabOrder = 3
      OnClick = CPUCyclesChange
    end
    object CyclesDownEdit: TSpinEdit
      Left = 16
      Top = 257
      Width = 69
      Height = 24
      MaxValue = 50000
      MinValue = 1
      TabOrder = 8
      Value = 20
    end
    object CyclesUpComboBox: TComboBox
      Left = 112
      Top = 199
      Width = 145
      Height = 23
      Style = csDropDownList
      TabOrder = 7
      OnChange = CyclesUpComboBoxChange
    end
    object CyclesUpEdit: TSpinEdit
      Left = 16
      Top = 198
      Width = 69
      Height = 24
      MaxValue = 50000
      MinValue = 1
      TabOrder = 6
      Value = 500
    end
    object CyclesDownComboBox: TComboBox
      Left = 112
      Top = 257
      Width = 145
      Height = 23
      Style = csDropDownList
      TabOrder = 9
      OnChange = CyclesDownComboBoxChange
    end
    object SpinEditTargetFPS: TSpinEdit
      Left = 112
      Top = 59
      Width = 57
      Height = 24
      MaxValue = 120
      MinValue = 10
      TabOrder = 10
      Value = 120
    end
    object CheckBoxTargetFPS: TCheckBox
      Left = 175
      Top = 62
      Width = 95
      Height = 17
      Caption = 'Target FPS'
      TabOrder = 11
      OnClick = CPUCyclesChange
    end
  end
  object CPUTypeComboBox: TComboBox
    Left = 312
    Top = 43
    Width = 145
    Height = 23
    Style = csDropDownList
    TabOrder = 1
  end
  object GroupBox1: TGroupBox
    Left = 303
    Top = 351
    Width = 242
    Height = 128
    Caption = 'CPU Features'
    TabOrder = 3
    object lblFPUType: TLabel
      Left = 112
      Top = 59
      Width = 47
      Height = 15
      Caption = 'FPU type'
    end
    object lblBIOSPost: TLabel
      Left = 112
      Top = 91
      Width = 57
      Height = 15
      Caption = 'BIOS POST'
    end
    object cbEnableSSE2: TCheckBox
      Left = 16
      Top = 32
      Width = 193
      Height = 17
      Caption = 'Enable SSE2'
      TabOrder = 0
    end
    object cbFPUType: TComboBox
      Left = 16
      Top = 56
      Width = 88
      Height = 23
      Style = csDropDownList
      TabOrder = 1
    end
    object cbBIOSPost: TComboBox
      Left = 16
      Top = 88
      Width = 88
      Height = 23
      Style = csDropDownList
      TabOrder = 2
    end
  end
end
