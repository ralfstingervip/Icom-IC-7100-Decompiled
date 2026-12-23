; ============================================================================
; Function: sub_FFF22AB1
; Address:  0xFFF22AB1 - 0xFFF22ACD (size=28 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF22766 (sub_FFF22762) [Code_Near_Call]
;   <- 0xFFF22A97 (sub_FFF22A0E) [Code_Near_Call]
; ============================================================================

sub_FFF22AB1:
  ; XREF IN: 0xFFF22766(Code_Near_Call), 0xFFF22A97(Code_Near_Call)
  FFF22AB1  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF22AB7  6601              mov.l   #0, r1
  FFF22AB9  F5550B            btst    #5, 0Bh[r5].b
  FFF22ABC  210E              bne.b   loc_FFF22ACA  ; XREF OUT: 0xFFF22ACA:loc_FFF22ACA
  FFF22ABE  B2D4              movu.b  0Ah[r5], r4
  FFF22AC0  FB3216AB0000      mov.l   #byte_AB16, r3  ; XREF OUT: 0x0000AB16:byte_AB16
  FFF22AC6  4434              cmp     [r3], r4
  FFF22AC8  2B04              ble.b   loc_FFF22ACC  ; XREF OUT: 0xFFF22ACC:loc_FFF22ACC
loc_FFF22ACA:
  ; XREF IN: 0xFFF22ABC(Code_Near_Jump)
  FFF22ACA  6611              mov.l   #1, r1
loc_FFF22ACC:
  ; XREF IN: 0xFFF22AC8(Code_Near_Jump)
  FFF22ACC  02                rts
