; ============================================================================
; Function: sub_FFF5A1A2
; Address:  0xFFF5A1A2 - 0xFFF5A1D4 (size=50 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5A390 (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A495 (sub_FFF5A396) [Code_Near_Call]
;   <- 0xFFF5A5AC (sub_FFF5A4AD) [Code_Near_Call]
; ============================================================================

sub_FFF5A1A2:
  ; XREF IN: 0xFFF5A390(Code_Near_Call), 0xFFF5A495(Code_Near_Call), 0xFFF5A5AC(Code_Near_Call)
  FFF5A1A2  FB3296FB0000      mov.l   #byte_FB96, r3  ; XREF OUT: 0x0000FB96:byte_FB96
  FFF5A1A8  5835              movu.b  [r3], r5
  FFF5A1AA  5B11              movu.b  r1, r1
  FFF5A1AC  FB4264FB0000      mov.l   #byte_FB64, r4  ; XREF OUT: 0x0000FB64:byte_FB64
  FFF5A1B2  4B14              add     r1, r4
  FFF5A1B4  6105              cmp     #0, r5
  FFF5A1B6  1F                bne.s   loc_FFF5A1BD  ; XREF OUT: 0xFFF5A1BD:loc_FFF5A1BD
  FFF5A1B7  6014              sub     #1, r4
  FFF5A1B9  F84400            mov.b   #0, [r4]
  FFF5A1BC  02                rts
loc_FFF5A1BD:
  ; XREF IN: 0xFFF5A1B6(Code_Near_Jump)
  FFF5A1BD  FB2230690000      mov.l   #byte_6930, r2  ; XREF OUT: 0x00006930:byte_6930
  FFF5A1C3  5C23              movu.w  [r2], r3
  FFF5A1C5  FB52CA680000      mov.l   #byte_68CA, r5  ; XREF OUT: 0x000068CA:byte_68CA
  FFF5A1CB  6014              sub     #1, r4
  FFF5A1CD  FE1153            mov.w   r3, [r1, r5]
  FFF5A1D0  F84401            mov.b   #1, [r4]
  FFF5A1D3  02                rts
