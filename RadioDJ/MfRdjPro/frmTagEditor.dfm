object frmTagEditor: TfrmTagEditor
  Left = 0
  Top = 0
  Margins.Left = 5
  Margins.Top = 5
  Margins.Right = 5
  Margins.Bottom = 5
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Tag Editor'
  ClientHeight = 507
  ClientWidth = 568
  Color = 5850948
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  DesignSize = (
    568
    507)
  PixelsPerInch = 96
  TextHeight = 15
  object lblPath: TLabel
    Left = 8
    Top = 12
    Width = 79
    Height = 17
    Hint = 
      'The selected file. Tags are read from this file, independently o' +
      'f the library display names. This path is read-only.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Path'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblArtist: TLabel
    Left = 8
    Top = 38
    Width = 79
    Height = 18
    Hint = 
      'Artist metadata stored in the file. Only an edited field is save' +
      'd. Multiple existing values are shown separated by semicolons.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Artist'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblTitle: TLabel
    Left = 8
    Top = 64
    Width = 79
    Height = 16
    Hint = 
      'Title metadata stored in the file. Changing it updates this file' +
      ' tag and this library field after a successful save.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Title'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblAlbum: TLabel
    Left = 8
    Top = 90
    Width = 79
    Height = 17
    Hint = 
      'Album name stored in the file. Leave the displayed value unchang' +
      'ed to preserve its original tag bytes.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Album'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblAlbumArtist: TLabel
    Left = 8
    Top = 116
    Width = 79
    Height = 18
    Hint = 
      'Main artist for the album. Only an edited field is saved; unsupp' +
      'orted or unsafe formats are read-only.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Album/Artist'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblGenre: TLabel
    Left = 8
    Top = 142
    Width = 79
    Height = 16
    Hint = 
      'Music genre stored in the file. Clearing an editable field remov' +
      'es that value when you save.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Genre'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblComposer: TLabel
    Left = 8
    Top = 168
    Width = 79
    Height = 17
    Hint = 
      'Composer metadata stored in the file. Untouched values and custo' +
      'm tags are preserved.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Composer'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblComment: TLabel
    Left = 8
    Top = 265
    Width = 79
    Height = 16
    Hint = 
      'The primary file comment. Other comment descriptions or language' +
      's remain untouched. Only an edited comment is saved.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Comment'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblYear: TLabel
    Left = 8
    Top = 199
    Width = 79
    Height = 18
    Hint = 
      'Whole year from 0 to 9999. Zero or empty clears the year/date ta' +
      'g. Changing an existing full date preserves its remaining date/t' +
      'ime suffix.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Year'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblTrackNo: TLabel
    Left = 193
    Top = 199
    Width = 80
    Height = 18
    Hint = 
      'Whole track number from 0 to 65535. Zero or empty clears the num' +
      'ber. An existing track total is preserved.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Track No'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblDiscNo: TLabel
    Left = 383
    Top = 199
    Width = 70
    Height = 18
    Hint = 
      'Whole disc number from 0 to 65535. Zero or empty clears the numb' +
      'er. An existing disc total is preserved.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Disc No'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblBPM: TLabel
    Left = 8
    Top = 226
    Width = 79
    Height = 16
    Hint = 
      'Non-negative tempo. MP4-family files require a whole number from' +
      ' 0 to 65535. Empty removes the value. Invalid input is reported ' +
      'below.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'BPM'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblKey: TLabel
    Left = 193
    Top = 226
    Width = 80
    Height = 16
    Hint = 
      'Musical key stored in the file, for example Am. Custom metadata ' +
      'and artwork are preserved when other fields change.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Key'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblGainDb: TLabel
    Left = 381
    Top = 228
    Width = 72
    Height = 16
    Hint = 
      'ReplayGain track gain in dB. Enter a number, including 0, or lea' +
      've empty to remove it. Album gain and peak tags are preserved.'
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Gain Db'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object lblStatus: TLabel
    Left = 8
    Top = 396
    Width = 546
    Height = 50
    Hint = 
      'Shows metadata availability, read-only reasons, saving progress ' +
      'and errors. Hover over the message to read its full text.'
    Anchors = [akLeft, akRight, akBottom]
    AutoSize = False
    Caption = 
      'File metadata is read when this editor opens. Only edited fields' +
      ' are saved.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    WordWrap = True
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 454
    Width = 568
    Height = 53
    Align = alBottom
    Color = 5850948
    ParentBackground = False
    TabOrder = 0
    object btnOk: TMPxpButton
      Left = 356
      Top = 10
      Width = 96
      Height = 36
      Hint = 
        'Save only edited fields in the background. Artwork, unedited tag' +
        's and media data are checked before the original file is replace' +
        'd. Errors appear below; the editor stays open for correction.'
      Alignment = taCenter
      AllowAllUp = True
      Caption = 'Ok'
      Color = 6303744
      ColorWhenDown = 11363625
      ColorWhenUp = 6303744
      ColorStyle = lcsQuicken
      Behavior = bbPushButton
      ImageIndexUnchecked = 1
      ImageIndexChecked = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      GlyphTransparentColor = clFuchsia
      GlyphTransparent = True
      HotTrackColor = 5850948
      HotTrackFont.Charset = DEFAULT_CHARSET
      HotTrackFont.Color = clWindowText
      HotTrackFont.Height = -18
      HotTrackFont.Name = 'Segoe UI'
      HotTrackFont.Style = []
      Layout = blGlyphRight
      LightColor = 12348265
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShadowColor = clSkyBlue
      ShowHint = True
      Style = bsModern
      OnClick = btnOkClick
    end
    object btnCancel: TMPxpButton
      Left = 458
      Top = 10
      Width = 96
      Height = 36
      Hint = 
        'Close without saving edits or changing the library record. Cance' +
        'l and closing are temporarily disabled during a save transaction' +
        '.'
      Alignment = taCenter
      AllowAllUp = True
      Caption = 'Cancel'
      Color = 6303744
      ColorWhenDown = 11363625
      ColorWhenUp = 6303744
      ColorStyle = lcsQuicken
      Behavior = bbPushButton
      ImageIndexUnchecked = 1
      ImageIndexChecked = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      GlyphTransparentColor = clFuchsia
      GlyphTransparent = True
      HotTrackColor = 5850948
      HotTrackFont.Charset = DEFAULT_CHARSET
      HotTrackFont.Color = clWindowText
      HotTrackFont.Height = -18
      HotTrackFont.Name = 'Segoe UI'
      HotTrackFont.Style = []
      Layout = blGlyphRight
      LightColor = 12348265
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShadowColor = clSkyBlue
      ShowHint = True
      Style = bsModern
      OnClick = btnCancelClick
    end
  end
  object edtPath: TEdit
    Left = 97
    Top = 10
    Width = 457
    Height = 24
    Hint = 
      'The selected file. Tags are read from this file, independently o' +
      'f the library display names. This path is read-only.'
    BevelInner = bvNone
    BevelKind = bkSoft
    BevelOuter = bvRaised
    BorderStyle = bsNone
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
  end
  object edtArtist: TEdit
    Left = 97
    Top = 36
    Width = 457
    Height = 24
    Hint = 
      'Artist metadata stored in the file. Only an edited field is save' +
      'd. Multiple existing values are shown separated by semicolons.'
    BevelInner = bvNone
    BevelKind = bkSoft
    BevelOuter = bvRaised
    BorderStyle = bsNone
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
  end
  object edtTitle: TEdit
    Left = 97
    Top = 62
    Width = 457
    Height = 24
    Hint = 
      'Title metadata stored in the file. Changing it updates this file' +
      ' tag and this library field after a successful save.'
    BevelInner = bvNone
    BevelKind = bkSoft
    BevelOuter = bvRaised
    BorderStyle = bsNone
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
  end
  object edtAlbum: TEdit
    Left = 97
    Top = 88
    Width = 457
    Height = 24
    Hint = 
      'Album name stored in the file. Leave the displayed value unchang' +
      'ed to preserve its original tag bytes.'
    BevelInner = bvNone
    BevelKind = bkSoft
    BevelOuter = bvRaised
    BorderStyle = bsNone
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 4
  end
  object edtAlbumArtist: TEdit
    Left = 97
    Top = 114
    Width = 457
    Height = 24
    Hint = 
      'Main artist for the album. Only an edited field is saved; unsupp' +
      'orted or unsafe formats are read-only.'
    BevelInner = bvNone
    BevelKind = bkSoft
    BevelOuter = bvRaised
    BorderStyle = bsNone
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 5
  end
  object edtGenre: TEdit
    Left = 97
    Top = 140
    Width = 457
    Height = 24
    Hint = 
      'Music genre stored in the file. Clearing an editable field remov' +
      'es that value when you save.'
    BevelInner = bvNone
    BevelKind = bkSoft
    BevelOuter = bvRaised
    BorderStyle = bsNone
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 6
  end
  object edtComposer: TEdit
    Left = 97
    Top = 166
    Width = 457
    Height = 24
    Hint = 
      'Composer metadata stored in the file. Untouched values and custo' +
      'm tags are preserved.'
    BevelInner = bvNone
    BevelKind = bkSoft
    BevelOuter = bvRaised
    BorderStyle = bsNone
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 7
  end
  object edtYear: TEdit
    Left = 97
    Top = 197
    Width = 90
    Height = 24
    Hint = 
      'Whole year from 0 to 9999. Zero or empty clears the year/date ta' +
      'g. Changing an existing full date preserves its remaining date/t' +
      'ime suffix.'
    BevelInner = bvNone
    BevelKind = bkSoft
    BevelOuter = bvRaised
    BorderStyle = bsNone
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 8
  end
  object edtTrackNo: TEdit
    Left = 284
    Top = 197
    Width = 90
    Height = 24
    Hint = 
      'Whole track number from 0 to 65535. Zero or empty clears the num' +
      'ber. An existing track total is preserved.'
    BevelInner = bvNone
    BevelKind = bkSoft
    BevelOuter = bvRaised
    BorderStyle = bsNone
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 9
  end
  object edtDiscNo: TEdit
    Left = 464
    Top = 197
    Width = 90
    Height = 24
    Hint = 
      'Whole disc number from 0 to 65535. Zero or empty clears the numb' +
      'er. An existing disc total is preserved.'
    BevelInner = bvNone
    BevelKind = bkSoft
    BevelOuter = bvRaised
    BorderStyle = bsNone
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 10
  end
  object edtBPM: TEdit
    Left = 97
    Top = 226
    Width = 90
    Height = 24
    Hint = 
      'Non-negative tempo. MP4-family files require a whole number from' +
      ' 0 to 65535. Empty removes the value. Invalid input is reported ' +
      'below.'
    BevelInner = bvNone
    BevelKind = bkSoft
    BevelOuter = bvRaised
    BorderStyle = bsNone
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 11
  end
  object edtKey: TEdit
    Left = 284
    Top = 225
    Width = 90
    Height = 24
    Hint = 
      'Musical key stored in the file, for example Am. Custom metadata ' +
      'and artwork are preserved when other fields change.'
    BevelInner = bvNone
    BevelKind = bkSoft
    BevelOuter = bvRaised
    BorderStyle = bsNone
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 12
  end
  object edtGainDb: TEdit
    Left = 464
    Top = 226
    Width = 90
    Height = 24
    Hint = 
      'ReplayGain track gain in dB. Enter a number, including 0, or lea' +
      've empty to remove it. Album gain and peak tags are preserved.'
    BevelInner = bvNone
    BevelKind = bkSoft
    BevelOuter = bvRaised
    BorderStyle = bsNone
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 13
  end
  object memComment: TMemo
    Left = 97
    Top = 263
    Width = 457
    Height = 124
    Hint = 
      'The primary file comment. Other comment descriptions or language' +
      's remain untouched. Only an edited comment is saved.'
    Color = 9216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ScrollBars = ssBoth
    ShowHint = True
    TabOrder = 14
  end
  object tmSave: TTimer
    Enabled = False
    Interval = 50
    OnTimer = SaveFinished
    Left = 32
    Top = 408
  end
end
