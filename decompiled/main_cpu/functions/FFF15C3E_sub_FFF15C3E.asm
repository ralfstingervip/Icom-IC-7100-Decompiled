; ============================================================================
; Function: sub_FFF15C3E
; Address:  0xFFF15C3E - 0xFFF15C65 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF14900 (sub_FFF14717) [Code_Near_Call]
; ============================================================================

sub_FFF15C3E:
  ; XREF IN: 0xFFF14900(Code_Near_Call)
  FFF15C3E  FB5250050000      mov.l   #byte_550, r5  ; XREF OUT: 0x00000550:byte_550
  FFF15C44  595294            movu.b  94h[r5], r2
  FFF15C47  6611              mov.l   #1, r1
  FFF15C49  6603              mov.l   #0, r3
  FFF15C4B  FB4254050000      mov.l   #byte_554, r4  ; XREF OUT: 0x00000554:byte_554
  FFF15C51  2E0F              bra.b   loc_FFF15C60  ; XREF OUT: 0xFFF15C60:loc_FFF15C60
loc_FFF15C53:
  ; XREF IN: 0xFFF15C62(Code_Near_Jump)
  FFF15C53  5845              movu.b  [r4], r5
  FFF15C55  75552A            cmp     #2Ah, r5 ; '*'
  FFF15C58  1C                bne.s   loc_FFF15C5C  ; XREF OUT: 0xFFF15C5C:loc_FFF15C5C
  FFF15C59  6601              mov.l   #0, r1
  FFF15C5B  02                rts
loc_FFF15C5C:
  ; XREF IN: 0xFFF15C58(Code_Near_Jump)
  FFF15C5C  6213              add     #1, r3
  FFF15C5E  6214              add     #1, r4
loc_FFF15C60:
  ; XREF IN: 0xFFF15C51(Code_Near_Jump)
  FFF15C60  4723              cmp     r2, r3
  FFF15C62  29F1              blt.b   loc_FFF15C53  ; XREF OUT: 0xFFF15C53:loc_FFF15C53
  FFF15C64  02                rts
