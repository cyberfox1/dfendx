object ModernProfileEditorGlideFrame: TModernProfileEditorGlideFrame
  Left = 0
  Top = 0
  Width = 621
  Height = 599
  TabOrder = 0
  object ScrollBox: TScrollBox
    Left = 0
    Top = 0
    Width = 621
    Height = 599
    VertScrollBar.Smooth = True
    VertScrollBar.Tracking = True
    Align = alClient
    BorderStyle = bsNone
    TabOrder = 0
    DesignSize = (
      621
      599)
    object GlideGroupBox: TGroupBox
      Left = 12
      Top = 12
      Width = 569
      Height = 408
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Glide'
      TabOrder = 0
      DesignSize = (
        569
        408)
      object lblVoodooModel: TLabel
        Left = 16
        Top = 52
        Width = 78
        Height = 15
        Caption = 'Voodoo Model'
      end
      object lblVoodooMSAA: TLabel
        Left = 176
        Top = 52
        Width = 33
        Height = 15
        Caption = 'MSAA'
      end
      object lblVoodooAnisotropy: TLabel
        Left = 336
        Top = 52
        Width = 58
        Height = 15
        Caption = 'Anisotropy'
      end
      object GlideEmulationLabel: TLabel
        Left = 16
        Top = 124
        Width = 109
        Height = 15
        Caption = 'GlideEmulationLabel'
      end
      object GlideEmulationPortLabel: TLabel
        Left = 176
        Top = 124
        Width = 131
        Height = 15
        Caption = 'GlideEmulationPortLabel'
      end
      object GlideEmulationLFBLabel: TLabel
        Left = 336
        Top = 124
        Width = 128
        Height = 15
        Caption = 'GlideEmulationLFBLabel'
      end
      object lblVoodooMemSize: TLabel
        Left = 16
        Top = 196
        Width = 141
        Height = 15
        Caption = 'Voodoo Memory Size (MB)'
      end
      object lblVoodooCard: TLabel
        Left = 176
        Top = 196
        Width = 140
        Height = 15
        Caption = 'Voodoo Card Performance'
      end
      object lblVoodooThreads: TLabel
        Left = 336
        Top = 196
        Width = 86
        Height = 15
        Caption = 'Voodoo Threads'
      end
      object lblBilinearFilt: TLabel
        Left = 16
        Top = 268
        Width = 85
        Height = 15
        Caption = 'Bilinear Filtering'
      end
      object lblVoodoScale: TLabel
        Left = 176
        Top = 268
        Width = 63
        Height = 15
        Caption = 'Scale Factor'
      end
      object lblVoodooGamma: TLabel
        Left = 336
        Top = 268
        Width = 42
        Height = 15
        Caption = 'Gamma'
      end
      object lblVoodooDither: TLabel
        Left = 16
        Top = 340
        Width = 32
        Height = 15
        Caption = 'Dither'
      end
      object lblVoodooScaleShader: TLabel
        Left = 176
        Top = 340
        Width = 66
        Height = 15
        Caption = 'Scale Shader'
      end
      object lblVoodooReadback: TLabel
        Left = 336
        Top = 340
        Width = 51
        Height = 15
        Caption = 'Readback'
      end
      object ActivateGlideCheckBox: TCheckBox
        Left = 16
        Top = 22
        Width = 537
        Height = 17
        Anchors = [akLeft, akTop, akRight]
        Caption = 'ActivateGlideCheckBox'
        TabOrder = 0
        OnClick = ActivateGlideCheckBoxClick
      end
      object cbVoodooModel: TComboBox
        Left = 16
        Top = 73
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 1
      end
      object cbVoodooMSAA: TComboBox
        Left = 176
        Top = 73
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 2
      end
      object cbVoodooAnisotropy: TComboBox
        Left = 336
        Top = 73
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 3
      end
      object GlideEmulationComboBox: TComboBox
        Left = 16
        Top = 145
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 4
      end
      object GlideEmulationPortComboBox: TComboBox
        Left = 176
        Top = 145
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 5
      end
      object GlideEmulationLFBComboBox: TComboBox
        Left = 336
        Top = 145
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 6
      end
      object cbVoodooMemory: TComboBox
        Left = 16
        Top = 217
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 7
      end
      object cbVoodooPerf: TComboBox
        Left = 176
        Top = 217
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 8
      end
      object cbVoodooThreads: TComboBox
        Left = 336
        Top = 217
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 9
      end
      object cbVoodooBilinear: TComboBox
        Left = 16
        Top = 289
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 10
      end
      object cbVoodooGamma: TComboBox
        Left = 336
        Top = 289
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 11
      end
      object cbVoodooScale: TComboBox
        Left = 176
        Top = 289
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 12
      end
      object cbVoodooDither: TComboBox
        Left = 16
        Top = 361
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 13
      end
      object cbVoodooScaleShader: TComboBox
        Left = 176
        Top = 361
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 14
      end
      object cbVoodooReadback: TComboBox
        Left = 336
        Top = 361
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 15
      end
    end
    object PowerVRGroupBox: TGroupBox
      Left = 12
      Top = 432
      Width = 569
      Height = 112
      Anchors = [akLeft, akTop, akRight]
      Caption = 'PowerVR'
      TabOrder = 1
      DesignSize = (
        569
        112)
      object lblPowerVRModel: TLabel
        Left = 16
        Top = 52
        Width = 84
        Height = 15
        Caption = 'PowerVR Model'
      end
      object lblPowerVRFilter: TLabel
        Left = 176
        Top = 52
        Width = 26
        Height = 15
        Caption = 'Filter'
      end
      object ActivatePowerVRCheckBox: TCheckBox
        Left = 16
        Top = 22
        Width = 537
        Height = 17
        Anchors = [akLeft, akTop, akRight]
        Caption = 'ActivatePowerVRCheckBox'
        TabOrder = 0
        OnClick = ActivatePowerVRCheckBoxClick
      end
      object cbPowerVRModel: TComboBox
        Left = 16
        Top = 73
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 1
      end
      object cbPowerVRFilter: TComboBox
        Left = 176
        Top = 73
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 2
      end
    end
    object VeriteGroupBox: TGroupBox
      Left = 12
      Top = 556
      Width = 569
      Height = 138
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Verite'
      TabOrder = 2
      DesignSize = (
        569
        138)
      object lblVeriteRisc: TLabel
        Left = 16
        Top = 24
        Width = 60
        Height = 15
        Caption = 'Verite RISC'
      end
      object lblVeriteMhz: TLabel
        Left = 176
        Top = 24
        Width = 99
        Height = 15
        Caption = 'Verite Clock (MHz)'
      end
      object lblVeriteRom: TLabel
        Left = 16
        Top = 80
        Width = 60
        Height = 15
        Caption = 'Verite ROM'
      end
      object cbVeriteRisc: TComboBox
        Left = 16
        Top = 43
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 0
      end
      object spinVeriteMhz: TSpinEdit
        Left = 176
        Top = 43
        Width = 145
        Height = 22
        MaxValue = 1000
        MinValue = 1
        TabOrder = 1
        Value = 25
      end
      object editVeriteRom: TEdit
        Left = 16
        Top = 99
        Width = 509
        Height = 23
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 2
      end
      object btnVeriteRomBrowse: TSpeedButton
        Left = 529
        Top = 99
        Width = 24
        Height = 23
        Anchors = [akTop, akRight]
        Caption = '...'
        OnClick = btnVeriteRomBrowseClick
      end
    end
    object ToadForceGroupBox: TGroupBox
      Left = 12
      Top = 706
      Width = 569
      Height = 138
      Anchors = [akLeft, akTop, akRight]
      Caption = 'ToadForce'
      TabOrder = 3
      object lblToadForceMemory: TLabel
        Left = 16
        Top = 24
        Width = 128
        Height = 15
        Caption = 'ToadForce Memory (MB)'
      end
      object lblToadForceRenderer: TLabel
        Left = 176
        Top = 24
        Width = 104
        Height = 15
        Caption = 'ToadForce Renderer'
      end
      object lblToadForceGamma: TLabel
        Left = 336
        Top = 24
        Width = 97
        Height = 15
        Caption = 'ToadForce Gamma'
      end
      object lblToadForceIdentity: TLabel
        Left = 16
        Top = 80
        Width = 96
        Height = 15
        Caption = 'ToadForce Identity'
      end
      object cbToadForceMemory: TComboBox
        Left = 16
        Top = 43
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 0
      end
      object cbToadForceRenderer: TComboBox
        Left = 176
        Top = 43
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 1
      end
      object cbToadForceGamma: TComboBox
        Left = 336
        Top = 43
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 2
      end
      object cbToadForceIdentity: TComboBox
        Left = 16
        Top = 99
        Width = 145
        Height = 23
        Style = csDropDownList
        TabOrder = 3
      end
    end
  end
end
