; ============================================================================
; Function: sub_FFF57275
; Address:  0xFFF57275 - 0xFFF572B9 (size=68 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4CB17 (sub_FFF4CB17) [Code_Near_Jump]
;   <- 0xFFF4D2BD (sub_FFF4D2B3) [Code_Near_Call]
;   <- 0xFFF572BF (sub_FFF572B9) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF57201 (sub_FFF57201) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF58D4D (sub_FFF58D4D) [Code_Near_Call]
;   -> 0xFFF58EA6 (sub_FFF58EA6) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF57275:
  ; XREF IN: 0xFFF4CB17(Code_Near_Jump), 0xFFF4D2BD(Code_Near_Call), 0xFFF572BF(Code_Near_Call)
  FFF57275  6E68              pushm   r6-r8
  FFF57277  6080              sub     #8, sp
  FFF57279  3988FF            bsr.w   sub_FFF57201  ; XREF OUT: 0xFFF57201:sub_FFF57201
  FFF5727C  EF16              mov.l   r1, r6
  FFF5727E  EF17              mov.l   r1, r7
  FFF57280  05D31900          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF57284  6618              mov.l   #1, r8
  FFF57286  4716              cmp     r1, r6
  FFF57288  282C              bge.b   loc_FFF572B4  ; XREF OUT: 0xFFF572B4:loc_FFF572B4
  FFF5728A  EF71              mov.l   r7, r1
  FFF5728C  05C11A00          bsr.a   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF57290  6101              cmp     #0, r1
  FFF57292  2022              beq.b   loc_FFF572B4  ; XREF OUT: 0xFFF572B4:loc_FFF572B4
  FFF57294  EF01              mov.l   sp, r1
  FFF57296  EF72              mov.l   r7, r2
  FFF57298  050E1C00          bsr.a   sub_FFF58EA6  ; XREF OUT: 0xFFF58EA6:sub_FFF58EA6
  FFF5729C  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF572A2  A8CD              mov.l   0Ch[r4], r5
  FFF572A4  EF01              mov.l   sp, r1
  FFF572A6  715229            add     #29h, r5, r2 ; ')'
  FFF572A9  6683              mov.l   #8, r3
  FFF572AB  05504302          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF572AF  6101              cmp     #0, r1
  FFF572B1  1B                bne.s   loc_FFF572B4  ; XREF OUT: 0xFFF572B4:loc_FFF572B4
  FFF572B2  6608              mov.l   #0, r8
loc_FFF572B4:
  ; XREF IN: 0xFFF57288(Code_Near_Jump), 0xFFF57292(Code_Near_Jump), 0xFFF572B1(Code_Near_Jump)
  FFF572B4  EF81              mov.l   r8, r1
  FFF572B6  3F6805            rtsd    #14h, r6-r8
