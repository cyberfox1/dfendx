object ModernProfileEditorMiscSettingsFrame: TModernProfileEditorMiscSettingsFrame
  Left = 0
  Top = 0
  Width = 621
  Height = 520
  TabOrder = 0
  DesignSize = (
    621
    520)
  object GameFixesGroupBox: TGroupBox
    Left = 12
    Top = 12
    Width = 597
    Height = 138
    Anchors = [akLeft, akTop, akRight]
    Caption = 'Game Fixes'
    TabOrder = 0
    DesignSize = (
      597
      138)
    object GameFixesLabel: TLabel
      Left = 16
      Top = 24
      Width = 57
      Height = 15
      Caption = 'Select fixes'
    end
    object GameFixesOffLabel: TLabel
      Left = 16
      Top = 80
      Width = 90
      Height = 15
      Caption = 'GameFixesOffLabel'
    end
    object GameFixesComboBox: TComboBox
      Left = 16
      Top = 43
      Width = 145
      Height = 23
      Style = csDropDownList
      TabOrder = 0
      OnChange = GameFixesComboBoxChange
    end
    object GameFixesOffEdit: TEdit
      Left = 16
      Top = 99
      Width = 565
      Height = 23
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 1
    end
  end
  object RewindGroupBox: TGroupBox
    Left = 12
    Top = 162
    Width = 597
    Height = 96
    Anchors = [akLeft, akTop, akRight]
    Caption = 'Rewind'
    TabOrder = 1
    object RewindCheckBox: TCheckBox
      Left = 16
      Top = 26
      Width = 145
      Height = 17
      Caption = 'Enable rewind'
      TabOrder = 0
      OnClick = RewindCheckBoxClick
    end
    object RewindMemoryLabel: TLabel
      Left = 176
      Top = 27
      Width = 110
      Height = 15
      Caption = 'Rewind memory (MB):'
    end
    object RewindMemoryEdit: TSpinEdit
      Left = 296
      Top = 23
      Width = 80
      Height = 24
      MaxValue = 4096
      MinValue = 16
      TabOrder = 1
      Value = 16
    end
    object RewindIntervalLabel: TLabel
      Left = 176
      Top = 58
      Width = 110
      Height = 15
      Caption = 'Rewind interval (s):'
    end
    object RewindIntervalEdit: TSpinEdit
      Left = 296
      Top = 54
      Width = 80
      Height = 24
      MaxValue = 60
      MinValue = 1
      TabOrder = 2
      Value = 2
    end
  end
end
