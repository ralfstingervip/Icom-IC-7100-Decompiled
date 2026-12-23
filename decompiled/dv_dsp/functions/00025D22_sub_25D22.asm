; ============================================================================
; Function: sub_25D22
; Address:  0x00025D22 - 0x00025D49 (size=39 bytes, chunks=1)
; Callers (2):
;   <- 0x000263BB (sub_26282) [Code_Near_Call]
;   <- 0x00027094 (sub_26FE2) [Code_Near_Call]
; Callees (2):
;   -> 0x00025D72 (sub_25D72) [Code_Near_Call]
;   -> 0x00025B96 (sub_25B96) [Code_Near_Call]
; ============================================================================

sub_25D22:
  ; XREF IN: 0x000263BB(Code_Near_Call), 0x00027094(Code_Near_Call)
  00025D22  50D5              pshboth XAR5
  00025D24  3876              psh     T3, T2
  00025D26  229A              mov     AR1, AR2
  00025D28  3D19              || mov #1, AR1
  00025D2A  EC01DE            amar    *AR0, XAR5
  00025D2D  7C000165          sub     #1, T1, T2
  00025D31  E6B300            mov     #0, *AR5(short(#1))
  00025D34  9E8A              xccpart AR2 == #0
  00025D36  080039            call    sub_25D72  ; XREF OUT: 0x00025D72:sub_25D72
  00025D39  ECA18E            amar    *AR5, XAR0
  00025D3C  2365              || mov T2, T1
  00025D3E  08FE55            call    sub_25B96  ; XREF OUT: 0x00025B96:sub_25B96
  00025D41  2664              sub     T2, T0
  00025D43  3B76              || pop T3, T2
  00025D45  50D4              popboth XAR5
  00025D47  4804              ret
