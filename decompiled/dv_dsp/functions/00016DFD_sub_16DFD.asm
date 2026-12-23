; ============================================================================
; Function: sub_16DFD
; Address:  0x00016DFD - 0x00016E1C (size=31 bytes, chunks=1)
; ============================================================================

sub_16DFD:
  00016DFD  7C0001A4          sub     #1, T0, AR2
  00016E01  52AE              mov     AR2, BRC0
  00016E03  1600FA            mov     #0Fh, BRC1
  00016E06  4A8C              rptblocal loc_16E16  ; XREF OUT: 0x00016E16:loc_16E16
  00016E08  3D09              || mov #0, AR1
  00016E0A  AA01              mov     *AR0, AR2
  00016E0C  4B86              || rptblocal loc_16E14  ; XREF OUT: 0x00016E14:loc_16E14
  00016E0E  1801BA            and     #1, AR2, AR3
  00016E11  21                || nop
  00016E12  24B9              add     AR3, AR1
loc_16E14:
  ; XREF IN: 0x00016E0C(Data_Informational)
  00016E14  50A1              sftl    AR2, #-1
loc_16E16:
  ; XREF IN: 0x00016E06(Data_Informational)
  00016E16  B403              amar    *AR0+
  00016E18  2294              mov     AR1, T0
  00016E1A  4804              ret
