; ============================================================================
; Function: sub_FFF40F54
; Address:  0xFFF40F54 - 0xFFF40F69 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40BF7 (sub_FFF40B62) [Code_Near_Call]
; ============================================================================

sub_FFF40F54:
  ; XREF IN: 0xFFF40BF7(Code_Near_Call)
  FFF40F54  FB3236370000      mov.l   #byte_3736, r3  ; XREF OUT: 0x00003736:byte_3736
  FFF40F5A  CC35              mov.b   [r3], r5
  FFF40F5C  CF11              mov.b   r1, r1
  FFF40F5E  DF55              mov.w   r5, r5
  FFF40F60  4315              sub     r1, r5
  FFF40F62  6A15              shar    #1, r5
  FFF40F64  C331              mov.b   r1, [r3]
  FFF40F66  CF51              mov.b   r5, r1
  FFF40F68  02                rts
