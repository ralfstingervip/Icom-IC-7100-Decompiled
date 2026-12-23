; ============================================================================
; Function: sub_FFF5ABCC
; Address:  0xFFF5ABCC - 0xFFF5AC50 (size=132 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5ACA5 (sub_FFF5AC75) [Code_Near_Call]
;   <- 0xFFF5ACD0 (sub_FFF5AC75) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF5AB36 (sub_FFF5AB36) [Code_Near_Call]
;   -> 0xFFF5AAFB (sub_FFF5AAFB) [Code_Near_Call]
;   -> 0xFFF5AA23 (sub_FFF5AA23) [Code_Near_Call]
;   -> 0xFFF5A9C0 (sub_FFF5A9C0) [Code_Near_Jump]
; ============================================================================

sub_FFF5ABCC:
  ; XREF IN: 0xFFF5ACA5(Code_Near_Call), 0xFFF5ACD0(Code_Near_Call)
  FFF5ABCC  6E6B              pushm   r6-r11
  FFF5ABCE  5B3A              movu.b  r3, r10
  FFF5ABD0  5B2B              movu.b  r2, r11
  FFF5ABD2  EF19              mov.l   r1, r9
  FFF5ABD4  754814            mov.l   #14h, r8
  FFF5ABD7  FB62F6FB0000      mov.l   #byte_FBF6, r6  ; XREF OUT: 0x0000FBF6:byte_FBF6
  FFF5ABDD  FB7248D00000      mov.l   #byte_D048, r7  ; XREF OUT: 0x0000D048:byte_D048
  FFF5ABE3  610A              cmp     #0, r10
  FFF5ABE5  2113              bne.b   loc_FFF5ABF8  ; XREF OUT: 0xFFF5ABF8:loc_FFF5ABF8
  FFF5ABE7  711908            add     #8, r1, r9
  FFF5ABEA  66A8              mov.l   #0Ah, r8
  FFF5ABEC  FB62A3FB0000      mov.l   #byte_FBA3, r6  ; XREF OUT: 0x0000FBA3:byte_FBA3
  FFF5ABF2  FB723ED00000      mov.l   #byte_D03E, r7  ; XREF OUT: 0x0000D03E:byte_D03E
loc_FFF5ABF8:
  ; XREF IN: 0xFFF5ABE5(Code_Near_Jump)
  FFF5ABF8  EFA2              mov.l   r10, r2
  FFF5ABFA  EF91              mov.l   r9, r1
  FFF5ABFC  393AFF            bsr.w   sub_FFF5AB36  ; XREF OUT: 0xFFF5AB36:sub_FFF5AB36
  FFF5ABFF  EF12              mov.l   r1, r2
  FFF5AC01  7551FF            cmp     #-1, r1
  FFF5AC04  2142              bne.b   loc_FFF5AC46  ; XREF OUT: 0xFFF5AC46:loc_FFF5AC46
  FFF5AC06  4468              cmp     [r6], r8
  FFF5AC08  2B0B              ble.b   loc_FFF5AC13  ; XREF OUT: 0xFFF5AC13:loc_FFF5AC13
  FFF5AC0A  EFA1              mov.l   r10, r1
  FFF5AC0C  39EFFE            bsr.w   sub_FFF5AAFB  ; XREF OUT: 0xFFF5AAFB:sub_FFF5AAFB
  FFF5AC0F  EF16              mov.l   r1, r6
  FFF5AC11  2E24              bra.b   loc_FFF5AC35  ; XREF OUT: 0xFFF5AC35:loc_FFF5AC35
loc_FFF5AC13:
  ; XREF IN: 0xFFF5AC08(Code_Near_Jump)
  FFF5AC13  611A              cmp     #1, r10
  FFF5AC15  201B              beq.b   loc_FFF5AC30  ; XREF OUT: 0xFFF5AC30:loc_FFF5AC30
  FFF5AC17  755BFF            cmp     #-1, r11
  FFF5AC1A  2016              beq.b   loc_FFF5AC30  ; XREF OUT: 0xFFF5AC30:loc_FFF5AC30
  FFF5AC1C  FECB76            movu.b  [r11, r7], r6
  FFF5AC1F  EFA3              mov.l   r10, r3
  FFF5AC21  EF92              mov.l   r9, r2
  FFF5AC23  EF61              mov.l   r6, r1
  FFF5AC25  39FEFD            bsr.w   sub_FFF5AA23  ; XREF OUT: 0xFFF5AA23:sub_FFF5AA23
  FFF5AC28  EF61              mov.l   r6, r1
  FFF5AC2A  EFB2              mov.l   r11, r2
  FFF5AC2C  EFA3              mov.l   r10, r3
  FFF5AC2E  2E1D              bra.b   loc_FFF5AC4B  ; XREF OUT: 0xFFF5AC4B:loc_FFF5AC4B
loc_FFF5AC30:
  ; XREF IN: 0xFFF5AC15(Code_Near_Jump), 0xFFF5AC1A(Code_Near_Jump)
  FFF5AC30  6017              sub     #1, r7
  FFF5AC32  FEC876            movu.b  [r8, r7], r6
loc_FFF5AC35:
  ; XREF IN: 0xFFF5AC11(Code_Near_Jump)
  FFF5AC35  EFA3              mov.l   r10, r3
  FFF5AC37  EF92              mov.l   r9, r2
  FFF5AC39  EF61              mov.l   r6, r1
  FFF5AC3B  39E8FD            bsr.w   sub_FFF5AA23  ; XREF OUT: 0xFFF5AA23:sub_FFF5AA23
  FFF5AC3E  7542FF            mov.l   #-1, r2
  FFF5AC41  EFA3              mov.l   r10, r3
  FFF5AC43  EF61              mov.l   r6, r1
  FFF5AC45  0E                bra.s   loc_FFF5AC4B  ; XREF OUT: 0xFFF5AC4B:loc_FFF5AC4B
loc_FFF5AC46:
  ; XREF IN: 0xFFF5AC04(Code_Near_Jump)
  FFF5AC46  FEC271            movu.b  [r2, r7], r1
  FFF5AC49  EFA3              mov.l   r10, r3
loc_FFF5AC4B:
  ; XREF IN: 0xFFF5AC2E(Code_Near_Jump), 0xFFF5AC45(Code_Near_Jump)
  FFF5AC4B  6F6B              popm    r6-r11
  FFF5AC4D  3873FD            bra.w   sub_FFF5A9C0  ; XREF OUT: 0xFFF5A9C0:sub_FFF5A9C0
