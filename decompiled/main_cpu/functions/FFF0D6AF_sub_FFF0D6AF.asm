; ============================================================================
; Function: sub_FFF0D6AF
; Address:  0xFFF0D6AF - 0xFFF0D6E7 (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0C943 (sub_FFF0C94B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0C2E0 (sub_FFF0C2E0) [Code_Near_Call]
;   -> 0xFFF0C2E8 (sub_FFF0C2E8) [Code_Near_Jump]
; ============================================================================

sub_FFF0D6AF:
  ; XREF IN: 0xFFF0C943(Code_Near_Call)
  FFF0D6AF  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0D6B5  F54213            btst    #2, 13h[r4].b
  FFF0D6B8  FCDB52            scgeu.l r5
  FFF0D6BB  202B              beq.b   loc_FFF0D6E6  ; XREF OUT: 0xFFF0D6E6:loc_FFF0D6E6
  FFF0D6BD  FB3216DA0000      mov.l   #byte_DA16, r3  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF0D6C3  B235              movu.b  8[r3], r5
  FFF0D6C5  755514            cmp     #14h, r5
  FFF0D6C8  231E              bltu.b  loc_FFF0D6E6  ; XREF OUT: 0xFFF0D6E6:loc_FFF0D6E6
  FFF0D6CA  F14A13            bclr    #2, 13h[r4].b
  FFF0D6CD  6661              mov.l   #6, r1
  FFF0D6CF  3911EC            bsr.w   sub_FFF0C2E0  ; XREF OUT: 0xFFF0C2E0:sub_FFF0C2E0
  FFF0D6D2  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0D6D8  3C4EE2            mov.b   #-1Eh, 0Eh[r4]
  FFF0D6DB  6611              mov.l   #1, r1
  FFF0D6DD  F14613            bset    #6, 13h[r4].b
  FFF0D6E0  F14111            bset    #1, 11h[r4].b
  FFF0D6E3  3805EC            bra.w   sub_FFF0C2E8  ; XREF OUT: 0xFFF0C2E8:sub_FFF0C2E8
loc_FFF0D6E6:
  ; XREF IN: 0xFFF0D6BB(Code_Near_Jump), 0xFFF0D6C8(Code_Near_Jump)
  FFF0D6E6  02                rts
