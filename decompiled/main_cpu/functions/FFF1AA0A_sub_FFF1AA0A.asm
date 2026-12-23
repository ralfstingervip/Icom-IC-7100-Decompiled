; ============================================================================
; Function: sub_FFF1AA0A
; Address:  0xFFF1AA0A - 0xFFF1AA5B (size=81 bytes, chunks=1)
; Callers (43):
;   <- 0xFFF078A8 (sub_FFF07847) [Code_Near_Call]
;   <- 0xFFF08082 (sub_FFF08046) [Code_Near_Call]
;   <- 0xFFF08E4E (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF08EAE (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF0A547 (sub_FFF0A529) [Code_Near_Call]
;   <- 0xFFF0A9BB (sub_FFF0A9AF) [Code_Near_Call]
;   <- 0xFFF0AAD0 (sub_FFF0AAC6) [Code_Near_Call]
;   <- 0xFFF0B361 (sub_FFF0B2CD) [Code_Near_Call]
;   <- 0xFFF0B392 (sub_FFF0B2CD) [Code_Near_Call]
;   <- 0xFFF0B3D9 (sub_FFF0B2CD) [Code_Near_Call]
;   <- 0xFFF0B4E8 (sub_FFF0B3EB) [Code_Near_Call]
;   <- 0xFFF1B4BE (sub_FFF1B4B4) [Code_Near_Call]
;   <- 0xFFF250B1 (sub_FFF2509E) [Code_Near_Call]
;   <- 0xFFF2514F (sub_FFF2513C) [Code_Near_Call]
;   <- 0xFFF2520B (sub_FFF251F8) [Code_Near_Call]
;   <- 0xFFF261A6 (sub_FFF26196) [Code_Near_Call]
;   <- 0xFFF26B54 (sub_FFF26A6F) [Code_Near_Call]
;   <- 0xFFF2D5FB (sub_FFF2D54C) [Code_Near_Call]
;   <- 0xFFF2DC1A (sub_FFF2DBDA) [Code_Near_Call]
;   <- 0xFFF2DC82 (sub_FFF2DC36) [Code_Near_Call]
;   <- 0xFFF2DCE1 (sub_FFF2DC9D) [Code_Near_Call]
;   <- 0xFFF2DD3D (sub_FFF2DCFC) [Code_Near_Call]
;   <- 0xFFF2FB68 (sub_FFF2FB0D) [Code_Near_Call]
;   <- 0xFFF2FBFE (sub_FFF2FB0D) [Code_Near_Call]
;   <- 0xFFF2FC48 (sub_FFF2FB0D) [Code_Near_Call]
;   <- 0xFFF2FDA6 (sub_FFF2FD51) [Code_Near_Call]
;   <- 0xFFF2FEB6 (sub_FFF2FE66) [Code_Near_Call]
;   <- 0xFFF32BBF (sub_FFF32B9E) [Code_Near_Call]
;   <- 0xFFF331C4 (sub_FFF331AB) [Code_Near_Call]
;   <- 0xFFF33EF3 (sub_FFF33EE9) [Code_Near_Call]
;   <- 0xFFF3D2A8 (sub_FFF3D28B) [Code_Near_Call]
;   <- 0xFFF3DED9 (sub_FFF3DEA8) [Code_Near_Call]
;   <- 0xFFF4AE3B (sub_FFF4AE0A) [Code_Near_Call]
;   <- 0xFFF4B309 (sub_FFF4B2A8) [Code_Near_Call]
;   <- 0xFFF56347 (sub_FFF56332) [Code_Near_Call]
;   <- 0xFFF5B919 (sub_FFF5B8E1) [Code_Near_Call]
;   <- 0xFFF5B980 (sub_FFF5B952) [Code_Near_Call]
;   <- 0xFFF5C315 (sub_FFF5C2E7) [Code_Near_Call]
;   <- 0xFFF5C386 (sub_FFF5C34E) [Code_Near_Call]
;   <- 0xFFF61F2C (sub_FFF61F0F) [Code_Near_Call]
;   <- 0xFFF620DF (sub_FFF620A7) [Code_Near_Call]
;   <- 0xFFF6C100 (sub_FFF6C0D4) [Code_Near_Call]
;   <- 0xFFF6C4EF (sub_FFF6C4CA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF1AA0A:
  ; XREF IN: 0xFFF078A8(Code_Near_Call), 0xFFF08082(Code_Near_Call), 0xFFF08E4E(Code_Near_Call), 0xFFF08EAE(Code_Near_Call), 0xFFF0A547(Code_Near_Call), 0xFFF0A9BB(Code_Near_Call), 0xFFF0AAD0(Code_Near_Call), 0xFFF0B361(Code_Near_Call), ... (+35)
  FFF1AA0A  6E68              pushm   r6-r8
  FFF1AA0C  FB4A1027          mov.l   #2710h, r4
  FFF1AA10  EF25              mov.l   r2, r5
  FFF1AA12  FC2745            divu    r4, r5
  FFF1AA15  FF2713            add     r1, r3, r7
  FFF1AA18  4F45              mul     r4, r5
  FFF1AA1A  EF26              mov.l   r2, r6
  FFF1AA1C  6027              sub     #2, r7
  FFF1AA1E  4352              sub     r5, r2
  FFF1AA20  EF38              mov.l   r3, r8
  FFF1AA22  EF71              mov.l   r7, r1
  FFF1AA24  5F22              movu.w  r2, r2
  FFF1AA26  39BCFF            bsr.w   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF1AA29  6138              cmp     #3, r8
  FFF1AA2B  2020              beq.b   loc_FFF1AA4B  ; XREF OUT: 0xFFF1AA4B:loc_FFF1AA4B
  FFF1AA2D  FB4A1027          mov.l   #2710h, r4
  FFF1AA31  FC2746            divu    r4, r6
  FFF1AA34  EF65              mov.l   r6, r5
  FFF1AA36  FC2745            divu    r4, r5
  FFF1AA39  4F45              mul     r4, r5
  FFF1AA3B  6027              sub     #2, r7
  FFF1AA3D  FF0256            sub     r5, r6, r2
  FFF1AA40  EF71              mov.l   r7, r1
  FFF1AA42  5F22              movu.w  r2, r2
  FFF1AA44  399EFF            bsr.w   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF1AA47  6148              cmp     #4, r8
  FFF1AA49  200F              beq.b   loc_FFF1AA58  ; XREF OUT: 0xFFF1AA58:loc_FFF1AA58
loc_FFF1AA4B:
  ; XREF IN: 0xFFF1AA2B(Code_Near_Jump)
  FFF1AA4B  FD78961027        divu    #2710h, r6
  FFF1AA50  5B61              movu.b  r6, r1
  FFF1AA52  3977FF            bsr.w   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF1AA55  FD2471            mov.b   r1, [-r7]
loc_FFF1AA58:
  ; XREF IN: 0xFFF1AA49(Code_Near_Jump)
  FFF1AA58  3F6803            rtsd    #0Ch, r6-r8
