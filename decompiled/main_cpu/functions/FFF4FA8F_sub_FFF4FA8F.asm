; ============================================================================
; Function: sub_FFF4FA8F
; Address:  0xFFF4FA8F - 0xFFF4FA9E (size=15 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF4D39F (sub_FFF4D399) [Code_Near_Call]
;   <- 0xFFF4D3C8 (sub_FFF4D3C2) [Code_Near_Call]
;   <- 0xFFF4D3ED (sub_FFF4D3E5) [Code_Near_Call]
;   <- 0xFFF4D419 (sub_FFF4D411) [Code_Near_Call]
;   <- 0xFFF4D444 (sub_FFF4D43C) [Code_Near_Call]
;   <- 0xFFF583CB (sub_FFF583B3) [Code_Near_Call]
; ============================================================================

sub_FFF4FA8F:
  ; XREF IN: 0xFFF4D39F(Code_Near_Call), 0xFFF4D3C8(Code_Near_Call), 0xFFF4D3ED(Code_Near_Call), 0xFFF4D419(Code_Near_Call), 0xFFF4D444(Code_Near_Call), 0xFFF583CB(Code_Near_Call)
  FFF4FA8F  5B11              movu.b  r1, r1
  FFF4FA91  FB524C3F0000      mov.l   #byte_3F4C, r5  ; XREF OUT: 0x00003F4C:byte_3F4C
  FFF4FA97  6C21              shll    #2, r1
  FFF4FA99  4B15              add     r1, r5
  FFF4FA9B  EC51              mov.l   [r5], r1
  FFF4FA9D  02                rts
