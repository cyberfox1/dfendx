object ModernProfileEditorImageQualityFrame: TModernProfileEditorImageQualityFrame
  Left = 0
  Top = 0
  Width = 621
  Height = 576
  TabOrder = 0
  DesignSize = (
    621
    576)
  object DeinterlacingLabel: TLabel
    Left = 24
    Top = 16
    Width = 98
    Height = 15
    Caption = 'DeinterlacingLabel'
  end
  object DeditheringLabel: TLabel
    Left = 200
    Top = 16
    Width = 90
    Height = 15
    Caption = 'DeditheringLabel'
  end
  object CrtColorProfileLabel: TLabel
    Left = 24
    Top = 80
    Width = 107
    Height = 15
    Caption = 'CrtColorProfileLabel'
  end
  object ColorSpaceLabel: TLabel
    Left = 200
    Top = 80
    Width = 88
    Height = 15
    Caption = 'ColorSpaceLabel'
  end
  object IntegerScalingLabel: TLabel
    Left = 376
    Top = 80
    Width = 103
    Height = 15
    Caption = 'IntegerScalingLabel'
  end
  object CompositeLabel: TLabel
    Left = 24
    Top = 379
    Width = 86
    Height = 15
    Caption = 'CompositeLabel'
  end
  object CompositeEraLabel: TLabel
    Left = 280
    Top = 379
    Width = 77
    Height = 15
    Caption = 'Composite Era'
  end
  object MonochromeLabel: TLabel
    Left = 24
    Top = 443
    Width = 107
    Height = 15
    Caption = 'Monochrome Mode'
  end
  object MonitorEffectsLabel: TLabel
    Left = 282
    Top = 443
    Width = 81
    Height = 15
    Caption = 'Monitor Effects'
  end
  object CrtCurvatureLabel: TLabel
    Left = 282
    Top = 507
    Width = 97
    Height = 15
    Caption = 'CRT Curvature (%)'
  end
  object CrtGlowLabel: TLabel
    Left = 416
    Top = 507
    Width = 72
    Height = 15
    Caption = 'CRT Glow (%)'
  end
  object DeinterlacingComboBox: TComboBox
    Left = 24
    Top = 35
    Width = 160
    Height = 23
    Style = csDropDownList
    TabOrder = 0
  end
  object DeditheringComboBox: TComboBox
    Left = 200
    Top = 35
    Width = 160
    Height = 23
    Style = csDropDownList
    TabOrder = 1
  end
  object CrtColorProfileComboBox: TComboBox
    Left = 24
    Top = 99
    Width = 160
    Height = 23
    Style = csDropDownList
    TabOrder = 2
  end
  object ColorSpaceComboBox: TComboBox
    Left = 200
    Top = 99
    Width = 160
    Height = 23
    Style = csDropDownList
    TabOrder = 3
  end
  object IntegerScalingComboBox: TComboBox
    Left = 376
    Top = 99
    Width = 160
    Height = 23
    Style = csDropDownList
    TabOrder = 4
  end
  object ImageAdjustmentsCheckBox: TCheckBox
    Left = 24
    Top = 144
    Width = 248
    Height = 17
    Caption = 'ImageAdjustmentsCheckBox'
    TabOrder = 5
    OnClick = ImageAdjustmentsCheckBoxClick
  end
  object RecordShaderCheckBox: TCheckBox
    Left = 280
    Top = 144
    Width = 256
    Height = 17
    Anchors = [akLeft, akTop, akRight]
    Caption = 'RecordShaderCheckBox'
    TabOrder = 6
  end
  object ImageAdjustmentsGroupBox: TGroupBox
    Left = 24
    Top = 176
    Width = 512
    Height = 185
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 7
    object BrightnessLabel: TLabel
      Left = 16
      Top = 24
      Width = 83
      Height = 15
      Caption = 'BrightnessLabel'
    end
    object ContrastLabel: TLabel
      Left = 176
      Top = 24
      Width = 73
      Height = 15
      Caption = 'ContrastLabel'
    end
    object SaturationLabel: TLabel
      Left = 336
      Top = 24
      Width = 82
      Height = 15
      Caption = 'SaturationLabel'
    end
    object ColorTemperatureLabel: TLabel
      Left = 16
      Top = 96
      Width = 124
      Height = 15
      Caption = 'ColorTemperatureLabel'
    end
    object BrightnessEdit: TSpinEdit
      Left = 16
      Top = 43
      Width = 80
      Height = 24
      MaxValue = 100
      MinValue = 0
      TabOrder = 0
      Value = 45
    end
    object ContrastEdit: TSpinEdit
      Left = 176
      Top = 43
      Width = 80
      Height = 24
      MaxValue = 100
      MinValue = 0
      TabOrder = 1
      Value = 65
    end
    object SaturationEdit: TSpinEdit
      Left = 336
      Top = 43
      Width = 80
      Height = 24
      MaxValue = 50
      MinValue = -50
      TabOrder = 2
      Value = 0
    end
    object ColorTemperatureComboBox: TComboBox
      Left = 16
      Top = 115
      Width = 160
      Height = 23
      Style = csDropDownList
      TabOrder = 3
    end
  end
  object CompositeComboBox: TComboBox
    Left = 24
    Top = 400
    Width = 160
    Height = 23
    Style = csDropDownList
    TabOrder = 8
  end
  object CompositeEraComboBox: TComboBox
    Left = 280
    Top = 400
    Width = 160
    Height = 23
    Style = csDropDownList
    TabOrder = 9
  end
  object MonochromeComboBox: TComboBox
    Left = 24
    Top = 464
    Width = 160
    Height = 23
    Style = csDropDownList
    TabOrder = 10
  end
  object MonitorEffectsComboBox: TComboBox
    Left = 282
    Top = 464
    Width = 160
    Height = 23
    Style = csDropDownList
    TabOrder = 11
  end
  object CrtCurvatureEdit: TSpinEdit
    Left = 282
    Top = 528
    Width = 80
    Height = 24
    MaxValue = 100
    MinValue = 0
    TabOrder = 12
    Value = 0
  end
  object CrtGlowEdit: TSpinEdit
    Left = 416
    Top = 528
    Width = 80
    Height = 24
    MaxValue = 100
    MinValue = 0
    TabOrder = 13
    Value = 0
  end
end
