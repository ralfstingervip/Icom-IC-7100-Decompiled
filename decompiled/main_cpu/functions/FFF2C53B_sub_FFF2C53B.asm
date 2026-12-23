; ============================================================================
; Function: sub_FFF2C53B
; Address:  0xFFF2C53B - 0xFFF2C54B (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3BAF2 (sub_FFF3BAE0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2C54D (sub_FFF2C54B) [Code_Near_Jump]
; ============================================================================

sub_FFF2C53B:
  ; XREF IN: 0xFFF3BAF2(Code_Near_Call)
  FFF2C53B  FB52B8C40000      mov.l   #byte_C4B8, r5  ; XREF OUT: 0x0000C4B8:byte_C4B8
  FFF2C541  5D517A            movu.w  0F4h[r5], r1
  FFF2C544  6A21              shar    #2, r1
  FFF2C546  6C21              shll    #2, r1
  FFF2C548  5B11              movu.b  r1, r1
  FFF2C54A  0B                bra.s   loc_FFF2C54D  ; XREF OUT: 0xFFF2C54D:loc_FFF2C54D
