; ============================================================================
; Function: sub_11815E40
; Address:  0x11815E40 - 0x11815E80 (size=64 bytes, chunks=1)
; Callers (4):
;   <- 0x11801288 (sub_118011E4) [Code_Near_Call]
;   <- 0x1180EED0 (sub_1180EE70) [Code_Near_Call]
;   <- 0x1181199C (pinit_ctor_5) [Code_Near_Call]
;   <- 0x11811ACC (pinit_ctor_7) [Code_Near_Call]
; ============================================================================

sub_11815E40:
  ; XREF IN: 0x11801288(Code_Near_Call), 0x1180EED0(Code_Near_Call), 0x1181199C(Code_Near_Call), 0x11811ACC(Code_Near_Call)
  11815E40  2854E602                  MVK     .S1    0FFFFCCA8h, A5
  11815E44  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x1181CCA8:dword_1181CCA8
  11815E48  EF01                      BNOP    .S2    B3, 0
  11815E4A  BC00              ||      LDW     .D1    *A5, A3
  11815E4C  2A46E602                  MVK     .S2    0FFFFCC8Ch, B5
  11815E50  2AC02902                  MVK     .S2    5380h, B4
  11815E54  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x1181CC8C:dword_1181CC8C
  11815E58  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11815380:sub_11815380
  11815E5C  100080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11815E60  74021402          ||      STW     .D1    A4, *A5
  11815E64  75029001                  STW     .D1    A3, *A4
  11815E68  F6021402          ||      STW     .D2    B4, *B5
  11815E6C  00000000                  NOP
  11815E70  00000000                  NOP
  11815E74  00000000                  NOP
  11815E78  00000000                  NOP
  11815E7C  00000000                  NOP
