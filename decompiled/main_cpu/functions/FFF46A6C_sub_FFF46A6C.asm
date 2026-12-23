; ============================================================================
; Function: sub_FFF46A6C
; Address:  0xFFF46A6C - 0xFFF46A7B (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF443A1 (sub_FFF44368) [Code_Near_Call]
; ============================================================================

sub_FFF46A6C:
  ; XREF IN: 0xFFF443A1(Code_Near_Call)
  FFF46A6C  FB12640C0000      mov.l   #byte_C64, r1  ; XREF OUT: 0x00000C64:byte_C64
  FFF46A72  754314            mov.l   #14h, r3
  FFF46A75  754220            mov.l   #20h, r2 ; ' '
  FFF46A78  7F88              sstr.b
  FFF46A7A  02                rts
