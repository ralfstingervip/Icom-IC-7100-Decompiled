; ============================================================================
; Function: sub_FFF450AE
; Address:  0xFFF450AE - 0xFFF450C3 (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF46448 (sub_FFF463A8) [Code_Near_Call]
;   <- 0xFFF46484 (sub_FFF463A8) [Code_Near_Call]
; ============================================================================

sub_FFF450AE:
  ; XREF IN: 0xFFF46448(Code_Near_Call), 0xFFF46484(Code_Near_Call)
  FFF450AE  EF12              mov.l   r1, r2
  FFF450B0  FB1290DC0000      mov.l   #byte_DC90, r1  ; XREF OUT: 0x0000DC90:byte_DC90
  FFF450B6  6653              mov.l   #5, r3
  FFF450B8  7F8F              smovf
  FFF450BA  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF450C0  F053              bset    #3, [r5].b
  FFF450C2  02                rts
