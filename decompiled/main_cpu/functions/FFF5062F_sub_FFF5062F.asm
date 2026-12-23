; ============================================================================
; Function: sub_FFF5062F
; Address:  0xFFF5062F - 0xFFF5065F (size=48 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF420FC (sub_FFF41F9C) [Code_Near_Call]
;   <- 0xFFF42105 (sub_FFF41F9C) [Code_Near_Call]
; ============================================================================

sub_FFF5062F:
  ; XREF IN: 0xFFF420FC(Code_Near_Call), 0xFFF42105(Code_Near_Call)
  FFF5062F  FB52BFD30000      mov.l   #byte_D3BF, r5  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF50635  B15C              movu.b  5[r5], r4
  FFF50637  6DD4              shll    #1Dh, r4
  FFF50639  69E4              shlr    #1Eh, r4
  FFF5063B  5B45              movu.b  r4, r5
  FFF5063D  6105              cmp     #0, r5
  FFF5063F  201F              beq.b   loc_FFF5065E  ; XREF OUT: 0xFFF5065E:loc_FFF5065E
  FFF50641  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF50647  F456              btst    #6, [r5].b
  FFF50649  2115              bne.b   loc_FFF5065E  ; XREF OUT: 0xFFF5065E:loc_FFF5065E
  FFF5064B  FB42C83F0000      mov.l   #byte_3FC8, r4  ; XREF OUT: 0x00003FC8:byte_3FC8
  FFF50651  F8493A02          mov.w   #23Ah, [r4]
  FFF50655  FB42C8E90000      mov.l   #byte_E9C8, r4  ; XREF OUT: 0x0000E9C8:byte_E9C8
  FFF5065B  F84401            mov.b   #1, [r4]
loc_FFF5065E:
  ; XREF IN: 0xFFF5063F(Code_Near_Jump), 0xFFF50649(Code_Near_Jump)
  FFF5065E  02                rts
