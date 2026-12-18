// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: Media Foundation - MFPack - Samples
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: frmPlaylistPlanner.pas
// Kind: Pascal Unit
// Release date: 15-12-2026
// Language: ENU
//
// Revision Version: 4.1.0
// Description: Modeless playlist planner dialog.
//
// Company: FactoryX
// Intiator(s): Tony (maXcomX), Carmen (carmenh).
// Contributor(s): Tony Kalf (maXcomX), Carmen (carmenh).
//
//------------------------------------------------------------------------------
// CHANGE LOG
// Date       Person              Reason
// ---------- ------------------- ----------------------------------------------
// 15/11/2026 All                 Eels release  SDK 10.0.28000.2705 (Windows 11)
//------------------------------------------------------------------------------
//
// Remarks: Requires Windows 10 or higher.
//          Please, read documentation carefully!
//
// Related objects: -
// Related projects: MfPackX410
// Known Issues: -
//
// Compiler version: 23 up to 35
// SDK version: 10.0.28000.2705
//
// Todo: -
//
// =============================================================================
// Source: FactoryX.Code.
// =============================================================================
//
// LICENSE
//
// The contents of this file are subject to the Mozilla Public License
// Version 2.0 (the "License"); you may not use this file except in
// compliance with the License. You may obtain a copy of the License at
// https://www.mozilla.org/en-US/MPL/2.0/
//
// Software distributed under the License is distributed on an "AS IS"
// basis, WITHOUT WARRANTY OF ANY KIND, either express or implied. See the
// License for the specific language governing rights and limitations
// under the License.
//
// Non commercial users may distribute this sourcecode provided that this
// header is included in full at the top of the file.
// Commercial users are not allowed to distribute this sourcecode as part of
// their product.
//
//==============================================================================
unit frmPlaylistPlanner;

interface

uses

  WinApi.Windows,
  System.SysUtils,
  System.Classes,
  System.Generics.Collections,
  System.UITypes,

  Vcl.Controls,
  Vcl.Graphics,
  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Grids,
  Vcl.Dialogs,

  MPxpButton,
  MfLWFileBrowser,
  RDJ_Common,
  RDJ.PlaylistDb,
  RDJ.PlaylistManager,
  RDJ.PlaylistTypes,
  RDJ.PlaylistPlanner,
  RDJ.PlaylistPlannerDb,
  RDJ.PlaylistPlannerPlayback;

type

  TfrmPlaylistPlanner = class(TForm)
    pnlBottom: TPanel;
    btnClose: TMPxpButton;
    PlannerPlans: TComboBox;
    PlannerName: TEdit;
    btnNewPlan: TMPxpButton;
    btnSavePlan: TMPxpButton;
    btnDeletePlan: TMPxpButton;
    btnCheckPlan: TMPxpButton;
    PlannerChannels: TComboBox;
    btnStartNow: TMPxpButton;
    btnArmSchedule: TMPxpButton;
    btnStopPlan: TMPxpButton;
    btnSkipEntry: TMPxpButton;
    btnRefreshPlaylists: TMPxpButton;
    lblRepeatDays: TLabel;
    PlannerMon: TCheckBox;
    PlannerTue: TCheckBox;
    PlannerWed: TCheckBox;
    PlannerThu: TCheckBox;
    PlannerFri: TCheckBox;
    PlannerSat: TCheckBox;
    PlannerSun: TCheckBox;
    lblRecurrenceHint: TLabel;
    pnlPlannerToolbar: TPanel;
    PlannerPlaylist: TComboBox;
    lblStartTime: TLabel;
    edtStartTime: TEdit;
    lblEndTime: TLabel;
    edtEndTime: TEdit;
    cbEndPolicy: TComboBox;
    lblFadeSeconds: TLabel;
    edtFadeSeconds: TEdit;
    chkEnabled: TCheckBox;
    chkRepeatToFill: TCheckBox;
    lblShowTitle: TLabel;
    edtShowTitle: TEdit;
    lblDjTitle: TLabel;
    edtDjTitle: TEdit;
    lblBumperFile: TLabel;
    edtBumperFile: TEdit;
    btnBrowseBumper: TMPxpButton;
    lblArtworkFile: TLabel;
    edtArtworkFile: TEdit;
    btnBrowseArtwork: TMPxpButton;
    btnAddEntry: TMPxpButton;
    btnApplyEntry: TMPxpButton;
    btnRemoveEntry: TMPxpButton;
    btnMoveUp: TMPxpButton;
    btnMoveDown: TMPxpButton;
    pnlEntryDetails: TPanel;
    mmoHistory: TMemo;
    lblStatus: TLabel;
    PlannerGrid: TStringGrid;
    pnlPlannerClient: TPanel;
    tmrRefresh: TTimer;
    FileBrowser: TMfLWFileBrowser;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure FormClose(Sender: TObject;
                         var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormHide(Sender: TObject);
    procedure FormKeyDown(Sender: TObject;
                           var Key: Word;
                           Shift: TShiftState);
    procedure Changed(Sender: TObject);
    procedure SelectPlan(Sender: TObject);
    procedure NewPlan(Sender: TObject);
    procedure SavePlan(Sender: TObject);
    procedure DeletePlan(Sender: TObject);
    procedure CheckPlan(Sender: TObject);
    procedure AddEntry(Sender: TObject);
    procedure UpdateEntry(Sender: TObject);
    procedure RemoveEntry(Sender: TObject);
    procedure MoveUp(Sender: TObject);
    procedure MoveDown(Sender: TObject);
    procedure BrowseBumper(Sender: TObject);
    procedure BrowseArtwork(Sender: TObject);
    procedure StartNow(Sender: TObject);
    procedure ArmSchedule(Sender: TObject);
    procedure StopPlan(Sender: TObject);
    procedure SkipEntry(Sender: TObject);
    procedure RefreshPlaylists(Sender: TObject);
    procedure TimerTick(Sender: TObject);
    procedure GridSelect(Sender: TObject;
                          ACol, ARow: Integer;
                          var CanSelect: Boolean);

  private

    FStore: TRDJPlannerDb;
    FManager: TRDJPlaylistManager;
    FPlayback: TRDJPlannerPlayback;
    FPlan: TRDJPlan;
    FWeekDays: array[TRDJPlanWeekDay] of TCheckBox;
    FLoading: Boolean;
    FDetailsDirty: Boolean;
    FPlanDirty: Boolean;
    FLastHistory: string;
    FOnVisibilityChanged: TNotifyEvent;

    procedure RefreshPlans;
    procedure RefreshGrid;
    procedure LoadDetails(const AIndex: Integer);
    function ReadDetails(): TRDJPlanItem;
    procedure ApplyDetails;
    procedure SaveCurrent;
    procedure ReadRepeatDays;
    function CanDiscard(): Boolean;
    procedure MoveEntry(const ADelta: Integer);
    procedure BrowseFile(AEdit: TEdit;
                          const AGraphics: Boolean);
    procedure StartPlan(const AScheduled: Boolean);

  protected

    procedure Notification(AComponent: TComponent;
                            Operation: TOperation); override;

  public

    procedure Initialize(ADb: TRDJPlaylistDb;
                          AManager: TRDJPlaylistManager;
                          APlayback: TRDJPlannerPlayback;
                          const AChannelCount: Integer);

    property OnVisibilityChanged: TNotifyEvent
      read FOnVisibilityChanged write FOnVisibilityChanged;
  end;

implementation

{$R *.dfm}


procedure TfrmPlaylistPlanner.FormCreate(Sender: TObject);
begin

  FLoading := True;
  FPlan := TRDJPlan.Create;
  FPlan.Name := PlannerName.Text;
  FWeekDays[pwdMonday] := PlannerMon;
  FWeekDays[pwdTuesday] := PlannerTue;
  FWeekDays[pwdWednesday] := PlannerWed;
  FWeekDays[pwdThursday] := PlannerThu;
  FWeekDays[pwdFriday] := PlannerFri;
  FWeekDays[pwdSaturday] := PlannerSat;
  FWeekDays[pwdSunday] := PlannerSun;
  FLoading := False;
end;


procedure TfrmPlaylistPlanner.FormDestroy(Sender: TObject);
begin

  if Assigned(tmrRefresh) then
    tmrRefresh.Enabled := False;
  if Assigned(FPlayback) then
    FPlayback.RemoveFreeNotification(Self);
  FreeAndNil(FPlan);
  FreeAndNil(FStore);
end;


procedure TfrmPlaylistPlanner.Notification(AComponent: TComponent;
                                        Operation: TOperation);
begin

  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (AComponent = FPlayback) then
    begin

      FPlayback := nil;
      if Assigned(tmrRefresh) then
        tmrRefresh.Enabled := False;
    end;
end;


procedure TfrmPlaylistPlanner.Initialize(ADb: TRDJPlaylistDb;
                                      AManager: TRDJPlaylistManager;
                                      APlayback: TRDJPlannerPlayback;
                                      const AChannelCount: Integer);
var
  I: Integer;

begin

  if Assigned(FStore) then
    Exit;

  FStore := TRDJPlannerDb.Create(ADb);
  FManager := AManager;
  FPlayback := APlayback;
  FPlayback.FreeNotification(Self);
  FLoading := True;
  try

    for I := 0 to AChannelCount - 1 do
      PlannerChannels.Items.Add('Channel ' + IntToStr(I + 1));
    if PlannerChannels.Items.Count > 0 then
      PlannerChannels.ItemIndex := 0;
    RefreshPlaylists(nil);
    RefreshPlans;
    RefreshGrid;
  finally

    FLoading := False;
  end;
  tmrRefresh.Enabled := True;
end;


procedure TfrmPlaylistPlanner.Changed(Sender: TObject);
var
  Day: TRDJPlanWeekDay;

begin

  if FLoading or (csLoading in ComponentState) then
    Exit;
  for Day := Low(TRDJPlanWeekDay) to High(TRDJPlanWeekDay) do
    if Sender = FWeekDays[Day] then
      begin

        FPlanDirty := True;
        Exit;
      end;
  if (Sender = PlannerName) or (Sender = PlannerChannels) then
    FPlanDirty := True
  else
    FDetailsDirty := True;
end;


procedure TfrmPlaylistPlanner.RefreshPlans;
var
  Plans: TList<TRDJPlanInfo>;
  I: Integer;

begin

  Plans := FStore.GetPlans();
  try

    PlannerPlans.Items.Clear;
    for I := 0 to Plans.Count - 1 do
      PlannerPlans.Items.AddObject(Plans[I].Name, TObject(NativeInt(Plans[I].PlanID)));
    PlannerPlans.ItemIndex := PlannerPlans.Items.IndexOfObject(TObject(NativeInt(FPlan.PlanID)));
  finally

    Plans.Free;
  end;
end;


procedure TfrmPlaylistPlanner.RefreshPlaylists(Sender: TObject);
var
  Playlists: TList<TRDJPlaylistInfo>;
  I: Integer;

begin

  Playlists := FManager.GetAllPlaylists();
  try

    PlannerPlaylist.Items.Clear;
    for I := 0 to Playlists.Count - 1 do
      PlannerPlaylist.Items.AddObject(Playlists[I].Name, TObject(NativeInt(Playlists[I].PlaylistID)));
    if PlannerPlaylist.Items.Count > 0 then
      PlannerPlaylist.ItemIndex := 0;
  finally

    Playlists.Free;
  end;
end;


procedure TfrmPlaylistPlanner.RefreshGrid;
var
  I, Selected: Integer;
  Item: TRDJPlanItem;

begin

  FLoading := True;
  try

    Selected := PlannerGrid.Row;
    if FPlan.Items.Count = 0 then
      PlannerGrid.RowCount := 2;
    if FPlan.Items.Count > 0 then
      PlannerGrid.RowCount := FPlan.Items.Count + 1;
    PlannerGrid.Rows[0].CommaText := 'Order,Enabled,Playlist,Start,End,Transition,Bumper,Show,DJ,Artwork';
    if FPlan.Items.Count = 0 then
      PlannerGrid.Rows[1].Clear;
    for I := 0 to FPlan.Items.Count - 1 do
      begin

        Item := FPlan.Items[I];
        PlannerGrid.Cells[0, I + 1] := IntToStr(I + 1);
        if Item.Enabled then
          PlannerGrid.Cells[1, I + 1] := 'Yes'
        else
          PlannerGrid.Cells[1, I + 1] := 'No';
        PlannerGrid.Cells[2, I + 1] := Item.PlaylistName;
        if Item.PlaylistName = '' then
          PlannerGrid.Cells[2, I + 1] := 'Missing playlist #' + IntToStr(Item.PlaylistID);
        PlannerGrid.Cells[3, I + 1] := RDJPlanTimeText(Item.StartMinute);
        PlannerGrid.Cells[4, I + 1] := RDJPlanTimeText(Item.EndMinute);
        if Item.EndPolicy = pepFinishTrack then
          PlannerGrid.Cells[5, I + 1] := 'Finish current track'
        else
          PlannerGrid.Cells[5, I + 1] := 'Fade at end';
        PlannerGrid.Cells[6, I + 1] := Item.BumperFile;
        PlannerGrid.Cells[7, I + 1] := Item.ShowTitle;
        PlannerGrid.Cells[8, I + 1] := Item.DjTitle;
        PlannerGrid.Cells[9, I + 1] := Item.ArtworkFile;
      end;
    if Selected >= PlannerGrid.RowCount then
      Selected := PlannerGrid.RowCount - 1;
    if Selected < 1 then
      Selected := 1;
    PlannerGrid.Row := Selected;
  finally

    FLoading := False;
  end;
end;


procedure TfrmPlaylistPlanner.LoadDetails(const AIndex: Integer);
var
  Item: TRDJPlanItem;

begin

  FLoading := True;
  try

    Item := RDJEmptyPlanItem();
    if (AIndex >= 0) and (AIndex < FPlan.Items.Count) then
      Item := FPlan.Items[AIndex];
    PlannerPlaylist.ItemIndex := PlannerPlaylist.Items.IndexOfObject(TObject(NativeInt(Item.PlaylistID)));
    if (Item.PlaylistID = 0) and (PlannerPlaylist.Items.Count > 0) then
      PlannerPlaylist.ItemIndex := 0;
    edtStartTime.Text := RDJPlanTimeText(Item.StartMinute);
    edtEndTime.Text := RDJPlanTimeText(Item.EndMinute);
    cbEndPolicy.ItemIndex := Ord(Item.EndPolicy);
    edtFadeSeconds.Text := IntToStr(Item.FadeSeconds);
    chkEnabled.Checked := Item.Enabled;
    chkRepeatToFill.Checked := Item.RepeatToFill;
    edtBumperFile.Text := Item.BumperFile;
    edtShowTitle.Text := Item.ShowTitle;
    edtDjTitle.Text := Item.DjTitle;
    edtArtworkFile.Text := Item.ArtworkFile;
  finally

    FLoading := False;
    FDetailsDirty := False;
  end;
end;


function TfrmPlaylistPlanner.ReadDetails(): TRDJPlanItem;
begin

  if PlannerPlaylist.ItemIndex < 0 then
    raise Exception.Create('Select a playlist for this entry.');

  Result := RDJEmptyPlanItem();
  Result.PlaylistID := NativeInt(PlannerPlaylist.Items.Objects[PlannerPlaylist.ItemIndex]);
  Result.PlaylistName := PlannerPlaylist.Text;
  Result.Enabled := chkEnabled.Checked;
  Result.StartMinute := RDJParsePlanTime(edtStartTime.Text);
  Result.EndMinute := RDJParsePlanTime(edtEndTime.Text);
  Result.EndPolicy := TRDJPlanEndPolicy(cbEndPolicy.ItemIndex);
  Result.FadeSeconds := StrToInt(edtFadeSeconds.Text);
  Result.RepeatToFill := chkRepeatToFill.Checked;
  Result.BumperFile := Trim(edtBumperFile.Text);
  Result.ShowTitle := Trim(edtShowTitle.Text);
  Result.DjTitle := Trim(edtDjTitle.Text);
  Result.ArtworkFile := Trim(edtArtworkFile.Text);
end;


procedure TfrmPlaylistPlanner.ApplyDetails;
begin

  if FDetailsDirty and (FPlan.Items.Count > 0) then
    begin

      FPlan.Items[PlannerGrid.Row - 1] := ReadDetails();
      FPlanDirty := True;
      FDetailsDirty := False;
    end;
end;


function TfrmPlaylistPlanner.CanDiscard(): Boolean;
begin

  Result := not (FPlanDirty or FDetailsDirty);
  if not Result then
    Result := MessageDlg('Discard unsaved plan changes?', mtConfirmation,
                          [mbYes, mbNo], 0) = mrYes;
end;


procedure TfrmPlaylistPlanner.SelectPlan(Sender: TObject);
var
  Loaded: TRDJPlan;
  ID: Integer;
  Day: TRDJPlanWeekDay;

begin

  if PlannerPlans.ItemIndex < 0 then
    Exit;
  if not CanDiscard() then
    begin

      RefreshPlans;
      Exit;
    end;

  ID := NativeInt(PlannerPlans.Items.Objects[PlannerPlans.ItemIndex]);
  try

    Loaded := FStore.LoadPlan(ID);
    FreeAndNil(FPlan);
    FPlan := Loaded;
    FLoading := True;
    PlannerName.Text := FPlan.Name;
    PlannerChannels.ItemIndex := FPlan.ChannelIndex;
    for Day := Low(TRDJPlanWeekDay) to High(TRDJPlanWeekDay) do
      FWeekDays[Day].Checked := Day in FPlan.RepeatWeekDays;
    FLoading := False;
    FPlanDirty := False;
    FDetailsDirty := False;
    RefreshGrid;
    LoadDetails(PlannerGrid.Row - 1);
  except

    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOK], 0);
  end;
end;


procedure TfrmPlaylistPlanner.NewPlan(Sender: TObject);
var
  Day: TRDJPlanWeekDay;

begin

  if not CanDiscard() then
    Exit;

  FreeAndNil(FPlan);
  FPlan := TRDJPlan.Create;
  FPlan.Name := 'New plan';
  FLoading := True;
  PlannerName.Text := FPlan.Name;
  PlannerPlans.ItemIndex := -1;
  for Day := Low(TRDJPlanWeekDay) to High(TRDJPlanWeekDay) do
    FWeekDays[Day].Checked := False;
  FLoading := False;
  FPlanDirty := False;
  FDetailsDirty := False;
  RefreshGrid;
  LoadDetails(-1);
end;


procedure TfrmPlaylistPlanner.SaveCurrent;
begin

  ApplyDetails;
  FPlan.Name := Trim(PlannerName.Text);
  FPlan.ChannelIndex := PlannerChannels.ItemIndex;
  ReadRepeatDays;
  FStore.SavePlan(FPlan);
  FPlanDirty := False;
  FDetailsDirty := False;
  RefreshPlans;
  RefreshGrid;
end;


procedure TfrmPlaylistPlanner.ReadRepeatDays;
var
  Day: TRDJPlanWeekDay;

begin

  FPlan.RepeatWeekDays := [];
  for Day := Low(TRDJPlanWeekDay) to High(TRDJPlanWeekDay) do
    if FWeekDays[Day].Checked then
      Include(FPlan.RepeatWeekDays, Day);
end;


procedure TfrmPlaylistPlanner.SavePlan(Sender: TObject);
begin

  try

    SaveCurrent;
    lblStatus.Caption := 'Plan saved. Changes apply when the plan is started again.';
  except

    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOK], 0);
  end;
end;


procedure TfrmPlaylistPlanner.DeletePlan(Sender: TObject);
begin

  if FPlan.PlanID = 0 then
    Exit;
  if MessageDlg('Delete this saved plan? Playlists and media files are preserved.',
                 mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  try

    FStore.DeletePlan(FPlan.PlanID);
    FPlanDirty := False;
    FDetailsDirty := False;
    NewPlan(nil);
    RefreshPlans;
  except

    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOK], 0);
  end;
end;


procedure TfrmPlaylistPlanner.CheckPlan(Sender: TObject);
var
  Issues: string;

begin

  try

    ApplyDetails;
    FPlan.Name := Trim(PlannerName.Text);
    FPlan.ChannelIndex := PlannerChannels.ItemIndex;
    ReadRepeatDays;
    Issues := FStore.CheckPlan(FPlan);
    if Issues = '' then
      Issues := 'Plan references are available. Playback still depends on supported audio and file availability when the plan runs.';
    MessageDlg(Issues, mtInformation, [mbOK], 0);
  except

    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOK], 0);
  end;
end;


procedure TfrmPlaylistPlanner.AddEntry(Sender: TObject);
begin

  try

    FPlan.Items.Add(ReadDetails());
    FPlanDirty := True;
    FDetailsDirty := False;
    RefreshGrid;
    PlannerGrid.Row := FPlan.Items.Count;
    LoadDetails(PlannerGrid.Row - 1);
  except

    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOK], 0);
  end;
end;


procedure TfrmPlaylistPlanner.UpdateEntry(Sender: TObject);
begin

  try

    ApplyDetails;
    RefreshGrid;
  except

    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOK], 0);
  end;
end;


procedure TfrmPlaylistPlanner.RemoveEntry(Sender: TObject);
begin

  if FPlan.Items.Count = 0 then
    Exit;

  FPlan.Items.Delete(PlannerGrid.Row - 1);
  FPlanDirty := True;
  FDetailsDirty := False;
  RefreshGrid;
  LoadDetails(PlannerGrid.Row - 1);
end;


procedure TfrmPlaylistPlanner.MoveEntry(const ADelta: Integer);
var
  Index: Integer;

begin

  Index := PlannerGrid.Row - 1;
  if (Index < 0) or (Index >= FPlan.Items.Count) or
     (Index + ADelta < 0) or (Index + ADelta >= FPlan.Items.Count) then
    Exit;

  ApplyDetails;
  FPlan.Items.Exchange(Index, Index + ADelta);
  FPlanDirty := True;
  RefreshGrid;
  PlannerGrid.Row := Index + ADelta + 1;
  LoadDetails(PlannerGrid.Row - 1);
end;


procedure TfrmPlaylistPlanner.MoveUp(Sender: TObject);
begin

  try

    MoveEntry(-1);
  except

    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOK], 0);
  end;
end;


procedure TfrmPlaylistPlanner.MoveDown(Sender: TObject);
begin

  try

    MoveEntry(1);
  except

    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOK], 0);
  end;
end;


procedure TfrmPlaylistPlanner.BrowseFile(AEdit: TEdit;
                                         const AGraphics: Boolean);
begin

  FileBrowser.FileFilter := fbxAudio;
  FileBrowser.Title := 'Select introduction bumper';
  if AGraphics then
    begin

      FileBrowser.FileFilter := fbxGraphics;
      FileBrowser.Title := 'Select show artwork';
    end;
  FileBrowser.InitialDirectory := ExtractFilePath(AEdit.Text);
  if FileBrowser.Execute then
    AEdit.Text := FileBrowser.FileURI;
end;


procedure TfrmPlaylistPlanner.BrowseBumper(Sender: TObject);
begin

  BrowseFile(edtBumperFile, False);
end;


procedure TfrmPlaylistPlanner.BrowseArtwork(Sender: TObject);
begin

  BrowseFile(edtArtworkFile, True);
end;


procedure TfrmPlaylistPlanner.StartPlan(const AScheduled: Boolean);
var
  Issues: string;

begin

  try

    if not Assigned(FPlayback) then
      raise Exception.Create('Planner playback is not available.');

    SaveCurrent;
    Issues := FStore.CheckPlan(FPlan);
    if Issues <> '' then
      raise Exception.Create(Issues);
    FPlayback.StartPlan(FPlan, AScheduled);
    TimerTick(nil);
  except

    on E: Exception do
      MessageDlg(E.Message, mtError, [mbOK], 0);
  end;
end;


procedure TfrmPlaylistPlanner.StartNow(Sender: TObject);
begin

  StartPlan(False);
end;


procedure TfrmPlaylistPlanner.ArmSchedule(Sender: TObject);
begin

  StartPlan(True);
end;


procedure TfrmPlaylistPlanner.StopPlan(Sender: TObject);
begin

  if Assigned(FPlayback) then
    FPlayback.StopPlan;
end;


procedure TfrmPlaylistPlanner.SkipEntry(Sender: TObject);
begin

  if Assigned(FPlayback) then
    FPlayback.SkipCurrent;
end;


procedure TfrmPlaylistPlanner.TimerTick(Sender: TObject);
var
  History: string;

begin

  if not Assigned(FPlayback) then
    Exit;

  lblStatus.Caption := FPlayback.Status;
  History := FPlayback.Planner.History.Text;
  if History <> FLastHistory then
    begin

      mmoHistory.Lines.Assign(FPlayback.Planner.History);
      FLastHistory := History;
    end;
end;


procedure TfrmPlaylistPlanner.GridSelect(Sender: TObject;
                                      ACol, ARow: Integer;
                                      var CanSelect: Boolean);
begin

  if FLoading or (ARow = PlannerGrid.Row) then
    Exit;
  try

    ApplyDetails;
    LoadDetails(ARow - 1);
  except

    on E: Exception do
      begin

        CanSelect := False;
        MessageDlg(E.Message, mtError, [mbOK], 0);
      end;
  end;
end;

procedure TfrmPlaylistPlanner.btnCloseClick(Sender: TObject);
begin

  Close();
end;


procedure TfrmPlaylistPlanner.FormClose(Sender: TObject;
                                        var Action: TCloseAction);
begin

  // Keep the editable plan available when the toggle opens this window again.
  Action := caHide;
end;


procedure TfrmPlaylistPlanner.FormShow(Sender: TObject);
begin

  ApplyDarkWindowFrame(Handle);
  SetWindowPos(Handle, HWND_TOPMOST, 0, 0, 0, 0,
                 SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE);
  if Assigned(FOnVisibilityChanged) then
    FOnVisibilityChanged(Self);
end;


procedure TfrmPlaylistPlanner.FormHide(Sender: TObject);
begin

  if Assigned(FOnVisibilityChanged) then
    FOnVisibilityChanged(Self);
end;


procedure TfrmPlaylistPlanner.FormKeyDown(Sender: TObject;
                                          var Key: Word;
                                          Shift: TShiftState);
begin

  if Key = VK_ESCAPE then
    begin

      Close();
      Key := 0;
    end;
end;

end.
