; ============================================================================
; Function: sub_FFF11FC6
; Address:  0xFFF11FC6 - 0xFFF11FE7 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11F2E (sub_FFF11F21) [Code_Near_Call]
; ============================================================================

sub_FFF11FC6:
  ; XREF IN: 0xFFF11F2E(Code_Near_Call)
  FFF11FC6  FB52362C0000      mov.l   #byte_2C36, r5  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11FCC  F55789            btst    #7, 89h[r5].b
  FFF11FCF  15                beq.s   loc_FFF11FD4  ; XREF OUT: 0xFFF11FD4:loc_FFF11FD4
  FFF11FD0  3C5305            mov.b   #5, 3[r5]
  FFF11FD3  0C                bra.s   loc_FFF11FD7  ; XREF OUT: 0xFFF11FD7:loc_FFF11FD7
loc_FFF11FD4:
  ; XREF IN: 0xFFF11FCF(Code_Near_Jump)
  FFF11FD4  3C5304            mov.b   #4, 3[r5]
loc_FFF11FD7:
  ; XREF IN: 0xFFF11FD3(Code_Near_Jump)
  FFF11FD7  3C5202            mov.b   #2, 2[r5]
  FFF11FDA  3D52C8            mov.w   #-38h, 4[r5]
  FFF11FDD  FB5204370000      mov.l   #byte_3704, r5  ; XREF OUT: 0x00003704:byte_3704
  FFF11FE3  3D5100            mov.w   #0, 2[r5]
  FFF11FE6  02                rts
