; ============================================================================
; Function: sub_FFF4A8A1
; Address:  0xFFF4A8A1 - 0xFFF4A8FB (size=90 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF09091 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF2C7AA (sub_FFF2C74E) [Code_Near_Call]
;   <- 0xFFF2D5DE (sub_FFF2D54C) [Code_Near_Call]
;   <- 0xFFF2FB44 (sub_FFF2FB0D) [Code_Near_Call]
;   <- 0xFFF33588 (sub_FFF33411) [Code_Near_Call]
;   <- 0xFFF33593 (sub_FFF33411) [Code_Near_Call]
;   <- 0xFFF4A92D (sub_FFF4A921) [Code_Near_Call]
; ============================================================================

sub_FFF4A8A1:
  ; XREF IN: 0xFFF09091(Code_Near_Call), 0xFFF2C7AA(Code_Near_Call), 0xFFF2D5DE(Code_Near_Call), 0xFFF2FB44(Code_Near_Call), 0xFFF33588(Code_Near_Call), 0xFFF33593(Code_Near_Call), 0xFFF4A92D(Code_Near_Call)
  FFF4A8A1  7EA6              push.l  r6
  FFF4A8A3  EF12              mov.l   r1, r2
  FFF4A8A5  FB6A1027          mov.l   #2710h, r6
  FFF4A8A9  FC2762            divu    r6, r2
  FFF4A8AC  EF15              mov.l   r1, r5
  FFF4A8AE  FC2765            divu    r6, r5
  FFF4A8B1  EF23              mov.l   r2, r3
  FFF4A8B3  4F65              mul     r6, r5
  FFF4A8B5  7613CF20          mul     #20CFh, r3
  FFF4A8B9  FF0451            sub     r5, r1, r4
  FFF4A8BC  FBFAE803          mov.l   #3E8h, r15
  FFF4A8C0  EF35              mov.l   r3, r5
  FFF4A8C2  FC27F5            divu    r15, r5
  FFF4A8C5  7712208000        mul     #8020h, r2
  FFF4A8CA  FF2125            add     r2, r5, r1
  FFF4A8CD  EF45              mov.l   r4, r5
  FFF4A8CF  7715208000        mul     #8020h, r5
  FFF4A8D4  7614CF20          mul     #20CFh, r4
  FFF4A8D8  7244F401          add     #1F4h, r4, r4
  FFF4A8DC  FC27F4            divu    r15, r4
  FFF4A8DF  4B45              add     r4, r5
  FFF4A8E1  EF34              mov.l   r3, r4
  FFF4A8E3  FC27F4            divu    r15, r4
  FFF4A8E6  4FF4              mul     r15, r4
  FFF4A8E8  FF0443            sub     r4, r3, r4
  FFF4A8EB  63A4              mul     #0Ah, r4
  FFF4A8ED  4B45              add     r4, r5
  FFF4A8EF  72558813          add     #1388h, r5, r5
  FFF4A8F3  FC2765            divu    r6, r5
  FFF4A8F6  4B51              add     r5, r1
  FFF4A8F8  3F6601            rtsd    #4, r6-r6
