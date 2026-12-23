; ============================================================================
; Function: sub_FFF26BB9
; Address:  0xFFF26BB9 - 0xFFF26BD2 (size=25 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF26A4A (sub_FFF26956) [Code_Near_Call]
;   <- 0xFFF26C22 (sub_FFF26C04) [Code_Near_Call]
;   <- 0xFFF27018 (sub_FFF26FF4) [Code_Near_Call]
;   <- 0xFFF3203C (sub_FFF31FF9) [Code_Near_Call]
;   <- 0xFFF32100 (sub_FFF3207C) [Code_Near_Call]
;   <- 0xFFF33E74 (sub_FFF33C9F) [Code_Near_Call]
; ============================================================================

sub_FFF26BB9:
  ; XREF IN: 0xFFF26A4A(Code_Near_Call), 0xFFF26C22(Code_Near_Call), 0xFFF27018(Code_Near_Call), 0xFFF3203C(Code_Near_Call), 0xFFF32100(Code_Near_Call), 0xFFF33E74(Code_Near_Call)
  FFF26BB9  EF1F              mov.l   r1, r15
  FFF26BBB  EF41              mov.l   r4, r1
  FFF26BBD  B104              movu.b  arg_0[sp], r4
  FFF26BBF  4313              sub     r1, r3
  FFF26BC1  5B35              movu.b  r3, r5
  FFF26BC3  5B23              movu.b  r2, r3
  FFF26BC5  4314              sub     r1, r4
  FFF26BC7  FF3253            mul     r5, r3, r2
  FFF26BCA  5B45              movu.b  r4, r5
  FFF26BCC  FC2352            div     r5, r2
  FFF26BCF  C3F2              mov.b   r2, [r15]
  FFF26BD1  02                rts
