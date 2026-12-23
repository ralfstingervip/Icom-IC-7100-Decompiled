; ============================================================================
; Function: _c_int00
; Address:  0x11815D00 - 0x11815D80 (size=128 bytes, chunks=1)
; Callers (1):
;   <- 0x1182DC0C (vec_RESET) [Code_Far_Jump]
; Callees (3):
;   -> 0x11815480 (_auto_init) [Code_Near_Call]
;   -> 0x11815E80 (_args_main) [Code_Near_Call]
;   -> 0x11815640 (exit) [Code_Near_Call]
; ============================================================================

_c_int00:
  ; XREF IN: 0x1182DC0C(Code_Far_Jump), 0x1182DC08(Data_Offset)
  11815D00  2AA6B707                  MVK     .S2    6F4Ch, B15
  11815D04  6AC18807                  MVKH    .S2    11820000h, B15  ; XREF OUT: 0x11826F4C:unk_11826F4C
  11815D08  F209BF07                  AND     .D2    -8, B15, B15
  11815D0C  2A846A07                  MVK     .S2    0FFFFD508h, B14
  11815D10  6AC10807                  MVKH    .S2    11820000h, B14  ; XREF OUT: 0x1182D508:__bss_dp_base
  11815D14  5AA30002                  MVK     .L2    0, B4
  11815D18  A2031009                  MVC     .S2    B4, FADCR
  11815D1C  A203100A                  MVC     .S2    B4, FMCR
  11815D20  2A402A02                  MVK     .S2    5480h, B4
  11815D24  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11815480:_auto_init
  11815D28  62031000                  B       .S2    B4  ; XREF OUT: 0x11815480:_auto_init
  11815D2C  28A85702                  MVK     .S1    0FFFFAF50h, A4
  11815D30  62418601                  ADDKPC  .S2    loc_11815D38, B3, 2  ; XREF OUT: 0x11815D38:loc_11815D38
  11815D34  68C10802                  MVKH    .S1    11820000h, A4  ; XREF OUT: 0x1182AF50:__cinit_table
loc_11815D38:
  ; XREF IN: 0x11815D30(Code_Near_Jump)
  11815D38  2840AF01                  MVK     .S1    5E80h, A3
  11815D3C  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11815E80:_args_main
  11815D40  00000000                  NOP
  11815D44  62130C00                  B       .S2X   A3  ; XREF OUT: 0x11815E80:_args_main
  11815D48  62818301                  ADDKPC  .S2    loc_11815D4C, B3, 4  ; XREF OUT: 0x11815D4C:loc_11815D4C
loc_11815D4C:
  ; XREF IN: 0x11815D48(Code_Near_Jump)
  11815D4C  2A202B02                  MVK     .S2    5640h, B4
  11815D50  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11815640:exit
  11815D54  62031000                  B       .S2    B4  ; XREF OUT: 0x11815640:exit
  11815D58  62618801                  ADDKPC  .S2    loc_11815D60, B3, 3  ; XREF OUT: 0x11815D60:loc_11815D60
  11815D5C  58A30402                  MVK     .L1    1, A4
loc_11815D60:
  ; XREF IN: 0x11815D58(Code_Near_Jump), 0x11815D60(Code_Near_Jump)
  11815D60  20A10000                  BNOP    .S1    loc_11815D60, 5  ; XREF OUT: 0x11815D60:loc_11815D60
  11815D64  00000000                  NOP
  11815D68  00000000                  NOP
  11815D6C  00000000                  NOP
  11815D70  00000000                  NOP
  11815D74  00000000                  NOP
  11815D78  00000000                  NOP
  11815D7C  00000000                  NOP
