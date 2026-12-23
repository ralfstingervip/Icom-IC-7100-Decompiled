; ============================================================================
; Function: sub_FFF4509D
; Address:  0xFFF4509D - 0xFFF450AE (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF46438 (sub_FFF463A8) [Code_Near_Call]
;   <- 0xFFF4647A (sub_FFF463A8) [Code_Near_Call]
; ============================================================================

sub_FFF4509D:
  ; XREF IN: 0xFFF46438(Code_Near_Call), 0xFFF4647A(Code_Near_Call)
  FFF4509D  FB528FDC0000      mov.l   #byte_DC8F, r5  ; XREF OUT: 0x0000DC8F:byte_DC8F
  FFF450A3  C351              mov.b   r1, [r5]
  FFF450A5  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF450AB  F053              bset    #3, [r5].b
  FFF450AD  02                rts
