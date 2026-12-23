; ============================================================================
; Function: sub_25D49
; Address:  0x00025D49 - 0x00025D72 (size=41 bytes, chunks=1)
; Callers (2):
;   <- 0x00027066 (sub_26FE2) [Code_Near_Call]
;   <- 0x0002A223 (sub_2A1F8) [Code_Near_Call]
; Callees (2):
;   -> 0x00025B96 (sub_25B96) [Code_Near_Call]
;   -> 0x00025D72 (sub_25D72) [Code_Near_Call]
; ============================================================================

sub_25D49:
  ; XREF IN: 0x00027066(Code_Near_Call), 0x0002A223(Code_Near_Call)
  00025D49  50D5              pshboth XAR5
  00025D4B  3876              psh     T3, T2
  00025D4D  EC01DE            amar    *AR0, XAR5
  00025D50  2356              || mov T1, T2
  00025D52  7C000156          sub     #1, T2, T1
  00025D56  2297              mov     AR1, T3
  00025D58  08FE3B            call    sub_25B96  ; XREF OUT: 0x00025B96:sub_25B96
  00025D5B  3C09              mov     #0, AR1
  00025D5D  237A              || mov T3, AR2
  00025D5F  ECA18E            amar    *AR5, XAR0
  00025D62  2365              || mov T2, T1
  00025D64  08000B            call    sub_25D72  ; XREF OUT: 0x00025D72:sub_25D72
  00025D67  E6B300            mov     #0, *AR5(short(#1))
  00025D6A  9E87              xccpart T3 == #0
  00025D6C  3A76              pop     T3, T2
  00025D6E  50D4              popboth XAR5
  00025D70  4804              ret
