; ============================================================================
; Function: sub_11806760
; Address:  0x11806760 - 0x11806790 (size=48 bytes, chunks=1)
; Callees (1):
;   -> 0x11806628 (sub_11806628) [Code_Near_Call]
; ============================================================================

sub_11806760:
  ; XREF IN: 0x11816924(Data_Offset), 0x1182B6D4(Data_Offset)
  11806760  F654BC01                  STW     .D2    B3, *B15--(8)
  11806764  280AB002                  MVK     .S1    6014h, A5
  11806768  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816014:unk_11816014
  1180676C  64029401                  LDW     .D1    *A5, A3
  11806770  2A563602                  MVK     .S2    6CACh, B4
  11806774  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816CAC:unk_11816CAC
  11806778  6E2C                      NOP            2
  1180677A  3500                      STW     .D2    A3, *B4
  1180677C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11806780  D80F9401                  MV      .L1    A5, A3
  11806784  74020C02                  STW     .D1    A4, *A3
  11806788  9BEA                      CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  1180678A  F771                      LDW     .D2    *++B15(8), B3
  1180678C  6E6C                      NOP            4
  1180678E  EFA1                      BNOP    .S2    B3, 5
