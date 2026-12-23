; ============================================================================
; Function: sub_FFF3E55A
; Address:  0xFFF3E55A - 0xFFF3E674 (size=282 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3E531 (sub_FFF3E4DD) [Code_Near_Call]
;   <- 0xFFF3E789 (sub_FFF3E76F) [Code_Near_Jump]
; Callees (9):
;   -> 0xFFF3E4A3 (sub_FFF3E4A3) [Code_Near_Call]
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
;   -> 0xFFF0E5D5 (sub_FFF0E5D5) [Code_Near_Call]
;   -> 0xFFF3F4A2 (sub_FFF3F4A2) [Code_Near_Call]
;   -> 0xFFF3E8BD (sub_FFF3E8BD) [Code_Near_Call]
;   -> 0xFFF35855 (sub_FFF35855) [Code_Near_Call]
;   -> 0xFFF3E87B (sub_FFF3E87B) [Code_Near_Call]
;   -> 0xFFF3E53F (sub_FFF3E53F) [Code_Near_Call]
;   -> 0xFFF3E674 (sub_FFF3E674) [Code_Near_Call]
; ============================================================================

sub_FFF3E55A:
  ; XREF IN: 0xFFF3E531(Code_Near_Call), 0xFFF3E789(Code_Near_Jump)
  FFF3E55A  6E6C              pushm   r6-r12
  FFF3E55C  5B1B              movu.b  r1, r11
  FFF3E55E  FB821C0A0000      mov.l   #byte_A1C, r8  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E564  6619              mov.l   #1, r9
  FFF3E566  660A              mov.l   #0, r10
  FFF3E568  FBC2F8090000      mov.l   #byte_9F8, r12  ; XREF OUT: 0x000009F8:byte_9F8
loc_FFF3E56E:
  ; XREF IN: 0xFFF3E5CF(Code_Near_Jump), 0xFFF3E5D9(Code_Near_Jump), 0xFFF3E5EA(Code_Near_Jump), 0xFFF3E620(Code_Near_Jump), 0xFFF3E626(Code_Near_Jump), 0xFFF3E652(Code_Near_Jump)
  FFF3E56E  F58712            btst    #7, 12h[r8].b
  FFF3E571  3AE400            beq.w   loc_FFF3E655  ; XREF OUT: 0xFFF3E655:loc_FFF3E655
  FFF3E574  6109              cmp     #0, r9
  FFF3E576  3ADF00            beq.w   loc_FFF3E655  ; XREF OUT: 0xFFF3E655:loc_FFF3E655
  FFF3E579  598111            movu.b  11h[r8], r1
  FFF3E57C  6607              mov.l   #0, r7
  FFF3E57E  3925FF            bsr.w   sub_FFF3E4A3  ; XREF OUT: 0xFFF3E4A3:sub_FFF3E4A3
  FFF3E581  EF16              mov.l   r1, r6
  FFF3E583  EC81              mov.l   [r8], r1
  FFF3E585  EF79              mov.l   r7, r9
  FFF3E587  05B9FFFC          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF3E58B  7C71              btst    #7, r1
  FFF3E58D  2119              bne.b   loc_FFF3E5A6  ; XREF OUT: 0xFFF3E5A6:loc_FFF3E5A6
  FFF3E58F  EF61              mov.l   r6, r1
  FFF3E591  054400FD          bsr.a   sub_FFF0E5D5  ; XREF OUT: 0xFFF0E5D5:sub_FFF0E5D5
  FFF3E595  6101              cmp     #0, r1
  FFF3E597  210F              bne.b   loc_FFF3E5A6  ; XREF OUT: 0xFFF3E5A6:loc_FFF3E5A6
  FFF3E599  EF61              mov.l   r6, r1
  FFF3E59B  05070F00          bsr.a   sub_FFF3F4A2  ; XREF OUT: 0xFFF3F4A2:sub_FFF3F4A2
  FFF3E59F  391E03            bsr.w   sub_FFF3E8BD  ; XREF OUT: 0xFFF3E8BD:sub_FFF3E8BD
  FFF3E5A2  45C114            cmp     14h[r12], r1
  FFF3E5A5  16                beq.s   loc_FFF3E5AB  ; XREF OUT: 0xFFF3E5AB:loc_FFF3E5AB
loc_FFF3E5A6:
  ; XREF IN: 0xFFF3E58D(Code_Near_Jump), 0xFFF3E597(Code_Near_Jump)
  FFF3E5A6  F18512            bset    #5, 12h[r8].b
  FFF3E5A9  6617              mov.l   #1, r7
loc_FFF3E5AB:
  ; XREF IN: 0xFFF3E5A5(Code_Near_Jump)
  FFF3E5AB  6107              cmp     #0, r7
  FFF3E5AD  2176              bne.b   loc_FFF3E623  ; XREF OUT: 0xFFF3E623:loc_FFF3E623
  FFF3E5AF  610B              cmp     #0, r11
  FFF3E5B1  2172              bne.b   loc_FFF3E623  ; XREF OUT: 0xFFF3E623:loc_FFF3E623
  FFF3E5B3  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3E5B9  F457              btst    #7, [r5].b
  FFF3E5BB  FCDB52            scgeu.l r5
  FFF3E5BE  715400            add     #0, r5, r4
  FFF3E5C1  210C              bne.b   loc_FFF3E5CD  ; XREF OUT: 0xFFF3E5CD:loc_FFF3E5CD
  FFF3E5C3  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF3E5C9  F452              btst    #2, [r5].b
  FFF3E5CB  2058              beq.b   loc_FFF3E623  ; XREF OUT: 0xFFF3E623:loc_FFF3E623
loc_FFF3E5CD:
  ; XREF IN: 0xFFF3E5C1(Code_Near_Jump)
  FFF3E5CD  6104              cmp     #0, r4
  FFF3E5CF  209F              beq.b   loc_FFF3E56E  ; XREF OUT: 0xFFF3E56E:loc_FFF3E56E
  FFF3E5D1  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF3E5D7  F452              btst    #2, [r5].b
  FFF3E5D9  2095              beq.b   loc_FFF3E56E  ; XREF OUT: 0xFFF3E56E:loc_FFF3E56E
  FFF3E5DB  F58512            btst    #5, 12h[r8].b
  FFF3E5DE  210E              bne.b   loc_FFF3E5EC  ; XREF OUT: 0xFFF3E5EC:loc_FFF3E5EC
  FFF3E5E0  FB4243DA0000      mov.l   #byte_DA43, r4  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF3E5E6  B445              movu.b  10h[r4], r5
  FFF3E5E8  6155              cmp     #5, r5
  FFF3E5EA  2B84              ble.b   loc_FFF3E56E  ; XREF OUT: 0xFFF3E56E:loc_FFF3E56E
loc_FFF3E5EC:
  ; XREF IN: 0xFFF3E5DE(Code_Near_Jump)
  FFF3E5EC  056972FF          bsr.a   sub_FFF35855  ; XREF OUT: 0xFFF35855:sub_FFF35855
  FFF3E5F0  FB52F8090000      mov.l   #byte_9F8, r5  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E5F6  5854              movu.b  [r5], r4
  FFF3E5F8  66DF              mov.l   #0Dh, r15
  FFF3E5FA  FF054F            sub     r4, r15, r5
  FFF3E5FD  6A15              shar    #1, r5
  FFF3E5FF  498511            add     11h[r8], r5
  FFF3E602  FB32200A0000      mov.l   #byte_A20, r3  ; XREF OUT: 0x00000A20:byte_A20
  FFF3E608  5B55              movu.b  r5, r5
  FFF3E60A  4B53              add     r5, r3
  FFF3E60C  4431              cmp     [r3], r1
  FFF3E60E  200C              beq.b   loc_FFF3E61A  ; XREF OUT: 0xFFF3E61A:loc_FFF3E61A
  FFF3E610  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3E616  F054              bset    #4, [r5].b
  FFF3E618  C331              mov.b   r1, [r3]
loc_FFF3E61A:
  ; XREF IN: 0xFFF3E60E(Code_Near_Jump)
  FFF3E61A  F18512            bset    #5, 12h[r8].b
  FFF3E61D  F18412            bset    #4, 12h[r8].b
  FFF3E620  384EFF            bra.w   loc_FFF3E56E  ; XREF OUT: 0xFFF3E56E:loc_FFF3E56E
loc_FFF3E623:
  ; XREF IN: 0xFFF3E5AD(Code_Near_Jump), 0xFFF3E5B1(Code_Near_Jump), 0xFFF3E5CB(Code_Near_Jump)
  FFF3E623  F58512            btst    #5, 12h[r8].b
  FFF3E626  3A48FF            beq.w   loc_FFF3E56E  ; XREF OUT: 0xFFF3E56E:loc_FFF3E56E
  FFF3E629  598511            movu.b  11h[r8], r5
  FFF3E62C  6619              mov.l   #1, r9
  FFF3E62E  6215              add     #1, r5
  FFF3E630  C78511            mov.b   r5, 11h[r8]
  FFF3E633  5B55              movu.b  r5, r5
  FFF3E635  44C5              cmp     [r12], r5
  FFF3E637  2916              blt.b   loc_FFF3E64D  ; XREF OUT: 0xFFF3E64D:loc_FFF3E64D
  FFF3E639  F58412            btst    #4, 12h[r8].b
  FFF3E63C  200E              beq.b   loc_FFF3E64A  ; XREF OUT: 0xFFF3E64A:loc_FFF3E64A
  FFF3E63E  59C114            movu.b  14h[r12], r1
  FFF3E641  FB221C0A0000      mov.l   #byte_A1C, r2  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E647  393402            bsr.w   sub_FFF3E87B  ; XREF OUT: 0xFFF3E87B:sub_FFF3E87B
loc_FFF3E64A:
  ; XREF IN: 0xFFF3E63C(Code_Near_Jump)
  FFF3E64A  39F5FE            bsr.w   sub_FFF3E53F  ; XREF OUT: 0xFFF3E53F:sub_FFF3E53F
loc_FFF3E64D:
  ; XREF IN: 0xFFF3E637(Code_Near_Jump)
  FFF3E64D  F18D12            bclr    #5, 12h[r8].b
  FFF3E650  661A              mov.l   #1, r10
  FFF3E652  381CFF            bra.w   loc_FFF3E56E  ; XREF OUT: 0xFFF3E56E:loc_FFF3E56E
loc_FFF3E655:
  ; XREF IN: 0xFFF3E571(Code_Near_Jump), 0xFFF3E576(Code_Near_Jump)
  FFF3E655  598111            movu.b  11h[r8], r1
  FFF3E658  394BFE            bsr.w   sub_FFF3E4A3  ; XREF OUT: 0xFFF3E4A3:sub_FFF3E4A3
  FFF3E65B  E78105            mov.l   r1, 14h[r8]
  FFF3E65E  610A              cmp     #0, r10
  FFF3E660  1D                bne.s   loc_FFF3E665  ; XREF OUT: 0xFFF3E665:loc_FFF3E665
  FFF3E661  610B              cmp     #0, r11
  FFF3E663  200E              beq.b   loc_FFF3E671  ; XREF OUT: 0xFFF3E671:loc_FFF3E671
loc_FFF3E665:
  ; XREF IN: 0xFFF3E660(Code_Near_Jump)
  FFF3E665  FB52F8090000      mov.l   #byte_9F8, r5  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E66B  F15618            bset    #6, 18h[r5].b
  FFF3E66E  390600            bsr.w   sub_FFF3E674  ; XREF OUT: 0xFFF3E674:sub_FFF3E674
loc_FFF3E671:
  ; XREF IN: 0xFFF3E663(Code_Near_Jump)
  FFF3E671  3F6C07            rtsd    #1Ch, r6-r12
