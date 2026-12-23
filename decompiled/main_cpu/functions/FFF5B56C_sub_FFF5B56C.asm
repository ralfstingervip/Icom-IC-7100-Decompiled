; ============================================================================
; Function: sub_FFF5B56C
; Address:  0xFFF5B56C - 0xFFF5B624 (size=184 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5B63D (sub_FFF5B624) [Code_Near_Call]
;   <- 0xFFF5C530 (sub_FFF5C4C1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF5C07A (sub_FFF5C07A) [Code_Near_Jump]
; ============================================================================

sub_FFF5B56C:
  ; XREF IN: 0xFFF5B63D(Code_Near_Call), 0xFFF5C530(Code_Near_Call)
  FFF5B56C  6E6B              pushm   r6-r11
  FFF5B56E  5B16              movu.b  r1, r6
  FFF5B570  FBB260D10000      mov.l   #byte_D160, r11  ; XREF OUT: 0x0000D160:byte_D160
  FFF5B576  FF28B6            add     r11, r6, r8
  FFF5B579  5889              movu.b  [r8], r9
  FFF5B57B  FBF21EFF0000      mov.l   #byte_FF1E, r15  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5B581  4B92              add     r9, r2
  FFF5B583  59F40D            movu.b  0Dh[r15], r4
  FFF5B586  5B27              movu.b  r2, r7
  FFF5B588  FF0A74            sub     r7, r4, r10
  FFF5B58B  601A              sub     #1, r10
  FFF5B58D  5BAA              movu.b  r10, r10
  FFF5B58F  4797              cmp     r9, r7
  FFF5B591  2123              bne.b   loc_FFF5B5B4  ; XREF OUT: 0xFFF5B5B4:loc_FFF5B5B4
  FFF5B593  75561A            cmp     #1Ah, r6
  FFF5B596  210D              bne.b   loc_FFF5B5A3  ; XREF OUT: 0xFFF5B5A3:loc_FFF5B5A3
  FFF5B598  717501            add     #1, r7, r5
  FFF5B59B  5B55              movu.b  r5, r5
  FFF5B59D  4745              cmp     r4, r5
  FFF5B59F  2012              beq.b   loc_FFF5B5B1  ; XREF OUT: 0xFFF5B5B1:loc_FFF5B5B1
  FFF5B5A1  2E13              bra.b   loc_FFF5B5B4  ; XREF OUT: 0xFFF5B5B4:loc_FFF5B5B4
loc_FFF5B5A3:
  ; XREF IN: 0xFFF5B596(Code_Near_Jump)
  FFF5B5A3  EF61              mov.l   r6, r1
  FFF5B5A5  39CB05            bsr.w   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF5B5A8  FF0597            sub     r9, r7, r5
  FFF5B5AB  6215              add     #1, r5
  FFF5B5AD  4715              cmp     r1, r5
  FFF5B5AF  2905              blt.b   loc_FFF5B5B4  ; XREF OUT: 0xFFF5B5B4:loc_FFF5B5B4
loc_FFF5B5B1:
  ; XREF IN: 0xFFF5B59F(Code_Near_Jump)
  FFF5B5B1  F884FF            mov.b   #-1, [r8]
loc_FFF5B5B4:
  ; XREF IN: 0xFFF5B591(Code_Near_Jump), 0xFFF5B5A1(Code_Near_Jump), 0xFFF5B5AF(Code_Near_Jump), 0xFFF5B5C5(Code_Near_Jump), 0xFFF5B5CB(Code_Near_Jump)
  FFF5B5B4  6216              add     #1, r6
  FFF5B5B6  5B66              movu.b  r6, r6
  FFF5B5B8  75561A            cmp     #1Ah, r6
  FFF5B5BB  2A12              bgt.b   loc_FFF5B5CD  ; XREF OUT: 0xFFF5B5CD:loc_FFF5B5CD
  FFF5B5BD  FF24B6            add     r11, r6, r4
  FFF5B5C0  5845              movu.b  [r4], r5
  FFF5B5C2  7555FF            cmp     #-1, r5
  FFF5B5C5  20EF              beq.b   loc_FFF5B5B4  ; XREF OUT: 0xFFF5B5B4:loc_FFF5B5B4
  FFF5B5C7  6015              sub     #1, r5
  FFF5B5C9  C345              mov.b   r5, [r4]
  FFF5B5CB  2EE9              bra.b   loc_FFF5B5B4  ; XREF OUT: 0xFFF5B5B4:loc_FFF5B5B4
loc_FFF5B5CD:
  ; XREF IN: 0xFFF5B5BB(Code_Near_Jump)
  FFF5B5CD  FB82FCD00000      mov.l   #byte_D0FC, r8  ; XREF OUT: 0x0000D0FC:byte_D0FC
  FFF5B5D3  FF2687            add     r8, r7, r6
  FFF5B5D6  5862              movu.b  [r6], r2
  FFF5B5D8  FB121EFF0000      mov.l   #byte_FF1E, r1  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5B5DE  6613              mov.l   #1, r3
  FFF5B5E0  05C0F4FB          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF5B5E4  610A              cmp     #0, r10
  FFF5B5E6  201F              beq.b   loc_FFF5B605  ; XREF OUT: 0xFFF5B605:loc_FFF5B605
  FFF5B5E8  716501            add     #1, r6, r5
  FFF5B5EB  EFA3              mov.l   r10, r3
  FFF5B5ED  4756              cmp     r5, r6
  FFF5B5EF  2A0A              bgt.b   loc_FFF5B5F9  ; XREF OUT: 0xFFF5B5F9:loc_FFF5B5F9
  FFF5B5F1  EF61              mov.l   r6, r1
  FFF5B5F3  EF52              mov.l   r5, r2
  FFF5B5F5  7F8F              smovf
  FFF5B5F7  2E0E              bra.b   loc_FFF5B605  ; XREF OUT: 0xFFF5B605:loc_FFF5B605
loc_FFF5B5F9:
  ; XREF IN: 0xFFF5B5EF(Code_Near_Jump)
  FFF5B5F9  FF2163            add     r6, r3, r1
  FFF5B5FC  FF2253            add     r5, r3, r2
  FFF5B5FF  6011              sub     #1, r1
  FFF5B601  6012              sub     #1, r2
  FFF5B603  7F8B              smovb
loc_FFF5B605:
  ; XREF IN: 0xFFF5B5E6(Code_Near_Jump), 0xFFF5B5F7(Code_Near_Jump)
  FFF5B605  FBF21EFF0000      mov.l   #byte_FF1E, r15  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5B60B  59F50D            movu.b  0Dh[r15], r5
  FFF5B60E  7544FF            mov.l   #-1, r4
  FFF5B611  6015              sub     #1, r5
  FFF5B613  C7F50D            mov.b   r5, 0Dh[r15]
  FFF5B616  5B55              movu.b  r5, r5
  FFF5B618  FE0584            mov.b   r4, [r5, r8]
  FFF5B61B  EF81              mov.l   r8, r1
  FFF5B61D  6602              mov.l   #0, r2
  FFF5B61F  6F6B              popm    r6-r11
  FFF5B621  38590A            bra.w   sub_FFF5C07A  ; XREF OUT: 0xFFF5C07A:sub_FFF5C07A
