; ============================================================================
; Function: sub_FFF1AC8D
; Address:  0xFFF1AC8D - 0xFFF1ACA2 (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3CF7D (sub_FFF3CF18) [Code_Near_Call]
;   <- 0xFFF3CFA2 (sub_FFF3CF8C) [Code_Near_Call]
; ============================================================================

sub_FFF1AC8D:
  ; XREF IN: 0xFFF3CF7D(Code_Near_Call), 0xFFF3CFA2(Code_Near_Call)
  FFF1AC8D  EF14              mov.l   r1, r4
  FFF1AC8F  4B21              add     r2, r1
  FFF1AC91  08                bra.s   loc_FFF1AC99  ; XREF OUT: 0xFFF1AC99:loc_FFF1AC99
loc_FFF1AC92:
  ; XREF IN: 0xFFF1AC9D(Code_Near_Jump)
  FFF1AC92  FD3835            movu.b  [r3+], r5
  FFF1AC95  6014              sub     #1, r4
  FFF1AC97  4B51              add     r5, r1
loc_FFF1AC99:
  ; XREF IN: 0xFFF1AC91(Code_Near_Jump)
  FFF1AC99  5B44              movu.b  r4, r4
  FFF1AC9B  6104              cmp     #0, r4
  FFF1AC9D  21F5              bne.b   loc_FFF1AC92  ; XREF OUT: 0xFFF1AC92:loc_FFF1AC92
  FFF1AC9F  5B11              movu.b  r1, r1
  FFF1ACA1  02                rts
