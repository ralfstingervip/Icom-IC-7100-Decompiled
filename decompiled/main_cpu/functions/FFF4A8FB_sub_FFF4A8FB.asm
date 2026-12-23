; ============================================================================
; Function: sub_FFF4A8FB
; Address:  0xFFF4A8FB - 0xFFF4A921 (size=38 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF0B3CF (sub_FFF0B2CD) [Code_Near_Call]
;   <- 0xFFF2C794 (sub_FFF2C74E) [Code_Near_Call]
;   <- 0xFFF2D58D (sub_FFF2D54C) [Code_Near_Call]
;   <- 0xFFF2FEA4 (sub_FFF2FE66) [Code_Near_Call]
;   <- 0xFFF4AE32 (sub_FFF4AE0A) [Code_Near_Call]
;   <- 0xFFF620C1 (sub_FFF620A7) [Code_Near_Call]
;   <- 0xFFF6C0F6 (sub_FFF6C0D4) [Code_Near_Call]
; ============================================================================

sub_FFF4A8FB:
  ; XREF IN: 0xFFF0B3CF(Code_Near_Call), 0xFFF2C794(Code_Near_Call), 0xFFF2D58D(Code_Near_Call), 0xFFF2FEA4(Code_Near_Call), 0xFFF4AE32(Code_Near_Call), 0xFFF620C1(Code_Near_Call), 0xFFF6C0F6(Code_Near_Call)
  FFF4A8FB  EF14              mov.l   r1, r4
  FFF4A8FD  FB3A1027          mov.l   #2710h, r3
  FFF4A901  EF15              mov.l   r1, r5
  FFF4A903  FC2734            divu    r3, r4
  FFF4A906  FC2735            divu    r3, r5
  FFF4A909  7614E80B          mul     #0BE8h, r4
  FFF4A90D  4F35              mul     r3, r5
  FFF4A90F  FF0551            sub     r5, r1, r5
  FFF4A912  7615E80B          mul     #0BE8h, r5
  FFF4A916  72558813          add     #1388h, r5, r5
  FFF4A91A  FC2735            divu    r3, r5
  FFF4A91D  FF2145            add     r4, r5, r1
  FFF4A920  02                rts
