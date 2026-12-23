; ============================================================================
; Function: sub_FFF3D0C2
; Address:  0xFFF3D0C2 - 0xFFF3D0DB (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF08602 (sub_FFF0855F) [Code_Near_Call]
;   <- 0xFFF08771 (sub_FFF0871A) [Code_Near_Call]
;   <- 0xFFF08DC9 (sub_FFF08D70) [Code_Near_Call]
; ============================================================================

sub_FFF3D0C2:
  ; XREF IN: 0xFFF08602(Code_Near_Call), 0xFFF08771(Code_Near_Call), 0xFFF08DC9(Code_Near_Call)
  FFF3D0C2  5B11              movu.b  r1, r1
  FFF3D0C4  FB529472F8FF      mov.l   #byte_FFF87294, r5; BE32 fn -> 0xFFF3CB75  ; XREF OUT: 0xFFF87294:byte_FFF87294
  FFF3D0CA  6C51              shll    #5, r1
  FFF3D0CC  4B15              add     r1, r5
  FFF3D0CE  EC54              mov.l   [r5], r4
  FFF3D0D0  7F14              jsr     r4
  FFF3D0D2  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3D0D8  F054              bset    #4, [r5].b
  FFF3D0DA  02                rts
