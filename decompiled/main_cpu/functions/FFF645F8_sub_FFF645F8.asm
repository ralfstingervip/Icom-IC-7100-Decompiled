; ============================================================================
; Function: sub_FFF645F8
; Address:  0xFFF645F8 - 0xFFF64601 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67E16 (sub_FFF67B96) [Code_Near_Call]
; ============================================================================

sub_FFF645F8:
  ; XREF IN: 0xFFF67E16(Code_Near_Call)
  FFF645F8  FB42BE180100      mov.l   #byte_118BE, r4  ; XREF OUT: 0x000118BE:byte_118BE
  FFF645FE  CC41              mov.b   [r4], r1
  FFF64600  02                rts
