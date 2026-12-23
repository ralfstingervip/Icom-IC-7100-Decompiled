; ============================================================================
; Function: sub_FFF51487
; Address:  0xFFF51487 - 0xFFF5149F (size=24 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF34209 (sub_FFF341FC) [Code_Near_Call]
;   <- 0xFFF3483A (sub_FFF34832) [Code_Near_Call]
;   <- 0xFFF34854 (sub_FFF3484C) [Code_Near_Call]
;   <- 0xFFF5258E (sub_FFF52546) [Code_Near_Jump]
; ============================================================================

sub_FFF51487:
  ; XREF IN: 0xFFF34209(Code_Near_Call), 0xFFF3483A(Code_Near_Call), 0xFFF34854(Code_Near_Call), 0xFFF5258E(Code_Near_Jump)
  FFF51487  FB42680D0000      mov.l   #byte_D68, r4  ; XREF OUT: 0x00000D68:byte_D68
  FFF5148D  5B11              movu.b  r1, r1
  FFF5148F  FED145            movu.w  [r1, r4], r5
  FFF51492  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51498  06C13502          sub     4[r3].uw, r5
  FFF5149C  903D              mov.w   r5, 2[r3]
  FFF5149E  02                rts
