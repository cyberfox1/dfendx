object ModernProfileEditorGraphicsFrame: TModernProfileEditorGraphicsFrame
  Left = 0
  Top = 0
  Width = 640
  Height = 586
  TabOrder = 0
  object WindowResolutionLabel: TLabel
    Left = 24
    Top = 13
    Width = 128
    Height = 15
    Caption = 'WindowResolutionLabel'
  end
  object FullscreenResolutionLabel: TLabel
    Left = 184
    Top = 13
    Width = 137
    Height = 15
    Caption = 'FullscreenResolutionLabel'
  end
  object WindowViewportLabel: TLabel
    Left = 24
    Top = 63
    Width = 92
    Height = 15
    Caption = 'WindowViewportLabel'
  end
  object WindowViewportParam1Label: TLabel
    Left = 184
    Top = 63
    Width = 88
    Height = 15
    Caption = 'WindowViewportParam1Label'
    Visible = False
  end
  object WindowViewportParam2Label: TLabel
    Left = 280
    Top = 63
    Width = 88
    Height = 15
    Caption = 'WindowViewportParam2Label'
    Visible = False
  end
  object FullscreenInfoLabel: TLabel
    Left = 40
    Top = 138
    Width = 281
    Height = 35
    AutoSize = False
    Caption = 'FullscreenInfoLabel'
    WordWrap = True
  end
  object VSyncLabel: TLabel
    Left = 349
    Top = 151
    Width = 32
    Height = 15
    Caption = 'VSync'
  end
  object lblPresMode: TLabel
    Left = 281
    Top = 181
    Width = 100
    Height = 15
    Caption = 'Presentation Mode'
  end
  object lblHostRate: TLabel
    Left = 316
    Top = 208
    Width = 65
    Height = 15
    Caption = 'Refresh Rate'
  end
  object WindowResolutionComboBox: TComboBox
    Left = 24
    Top = 32
    Width = 145
    Height = 23
    Style = csDropDownList
    TabOrder = 0
  end
  object FullscreenResolutionComboBox: TComboBox
    Left = 184
    Top = 32
    Width = 145
    Height = 23
    Style = csDropDownList
    TabOrder = 1
  end
  object WindowViewportComboBox: TComboBox
    Left = 24
    Top = 82
    Width = 145
    Height = 23
    Style = csDropDownList
    TabOrder = 3
    OnChange = WindowViewportComboBoxChange
  end
  object WindowViewportParam1Edit: TEdit
    Left = 184
    Top = 82
    Width = 88
    Height = 23
    NumbersOnly = True
    TabOrder = 4
    Visible = False
  end
  object WindowViewportParam2Edit: TEdit
    Left = 280
    Top = 82
    Width = 88
    Height = 23
    NumbersOnly = True
    TabOrder = 5
    Visible = False
  end
  object StartFullscreenCheckBox: TCheckBox
    Left = 24
    Top = 120
    Width = 344
    Height = 12
    Caption = 'StartFullscreenCheckBox'
    TabOrder = 6
  end
  object DoublebufferingCheckBox: TCheckBox
    Left = 24
    Top = 176
    Width = 217
    Height = 17
    Caption = 'DoublebufferingCheckBox'
    TabOrder = 7
  end
  object KeepAspectRatioCheckBox: TCheckBox
    Left = 24
    Top = 208
    Width = 217
    Height = 17
    Caption = 'KeepAspectRatioCheckBox'
    TabOrder = 8
  end
  object TextModeLinesRadioGroup: TRadioGroup
    Left = 3
    Top = 456
    Width = 169
    Height = 105
    Caption = 'TextModeLinesRadioGroup'
    ItemIndex = 0
    Items.Strings = (
      '25'
      '28'
      '50')
    TabOrder = 13
    Visible = False
  end
  object VGASettingsGroupBox: TGroupBox
    Left = 184
    Top = 456
    Width = 364
    Height = 105
    Caption = 'VGASettingsGroupBox'
    TabOrder = 14
    Visible = False
    object VGAChipsetLabel: TLabel
      Left = 16
      Top = 26
      Width = 91
      Height = 15
      Caption = 'VGAChipsetLabel'
    end
    object VideoRamLabel: TLabel
      Left = 199
      Top = 26
      Width = 82
      Height = 15
      Caption = 'VideoRamLabel'
    end
    object VGASettingsLabel: TLabel
      Left = 24
      Top = 76
      Width = 385
      Height = 34
      AutoSize = False
      Caption = 'This settings are only used if video card type is "vga".'
      Visible = False
      WordWrap = True
    end
    object VGAChipsetComboBox: TComboBox
      Left = 16
      Top = 47
      Width = 145
      Height = 23
      Style = csDropDownList
      Enabled = False
      TabOrder = 0
    end
    object VideoRamComboBox: TComboBox
      Left = 199
      Top = 47
      Width = 145
      Height = 23
      Style = csDropDownList
      TabOrder = 1
    end
  end
  object VSyncComboBox: TComboBox
    Left = 387
    Top = 148
    Width = 161
    Height = 23
    Style = csDropDownList
    TabOrder = 9
  end
  object rgScreenInactive: TRadioGroup
    Left = 387
    Top = 13
    Width = 161
    Height = 129
    Caption = 'When Screen Inactive'
    Items.Strings = (
      'Do nothing'
      'Mute'
      'Pause')
    TabOrder = 2
  end
  object GroupBox1: TGroupBox
    Left = 3
    Top = 240
    Width = 545
    Height = 210
    Caption = 'Render Options'
    TabOrder = 12
    object RenderLabel: TLabel
      Left = 17
      Top = 29
      Width = 38
      Height = 15
      Caption = 'Output'
    end
    object VideoCardLabel: TLabel
      Left = 176
      Top = 29
      Width = 83
      Height = 15
      Caption = 'VideoCardLabel'
    end
    object ScaleLabel: TLabel
      Left = 16
      Top = 87
      Width = 55
      Height = 15
      Caption = 'ScaleLabel'
    end
    object FrameSkipLabel: TLabel
      Left = 414
      Top = 88
      Width = 83
      Height = 15
      Caption = 'FrameSkipLabel'
    end
    object PixelShaderLabel: TLabel
      Left = 17
      Top = 148
      Width = 88
      Height = 15
      Caption = 'PixelShaderLabel'
    end
    object ShaderPresetLabel: TLabel
      Left = 332
      Top = 148
      Width = 88
      Height = 15
      Caption = 'PixelShaderLabel'
    end
    object RenderComboBox: TComboBox
      Left = 16
      Top = 50
      Width = 145
      Height = 23
      Style = csDropDownList
      TabOrder = 0
    end
    object VideoCardComboBox: TComboBox
      Left = 176
      Top = 50
      Width = 330
      Height = 23
      Style = csDropDownList
      TabOrder = 1
    end
    object ScaleComboBox: TComboBox
      Left = 16
      Top = 109
      Width = 385
      Height = 23
      Style = csDropDownList
      Constraints.MinWidth = 371
      TabOrder = 2
    end
    object FrameSkipEdit: TSpinEdit
      Left = 414
      Top = 109
      Width = 92
      Height = 24
      MaxValue = 10
      MinValue = 0
      TabOrder = 3
      Value = 0
    end
    object PixelShaderComboBox: TComboBox
      Left = 16
      Top = 169
      Width = 310
      Height = 23
      TabOrder = 4
      OnChange = PixelShaderComboBoxChange
    end
    object ShaderPresetComboBox: TComboBox
      Left = 332
      Top = 169
      Width = 208
      Height = 23
      TabOrder = 5
      OnChange = PixelShaderComboBoxChange
    end
  end
  object cbPresMode: TComboBox
    Left = 387
    Top = 177
    Width = 161
    Height = 23
    Style = csDropDownList
    TabOrder = 10
  end
  object cbHostRate: TComboBox
    Left = 387
    Top = 206
    Width = 161
    Height = 23
    Style = csDropDownList
    TabOrder = 11
  end
end
