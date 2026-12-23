; ============================================================================
; Function: sub_FFF205B8
; Address:  0xFFF205B8 - 0xFFF2066D (size=181 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF07A8C (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF07AC0 (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF07B12 (sub_FFF07938) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF204DA (sub_FFF204DA) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
; ============================================================================

sub_FFF205B8:
  ; XREF IN: 0xFFF07A8C(Code_Near_Call), 0xFFF07AC0(Code_Near_Call), 0xFFF07B12(Code_Near_Call)
  FFF205B8  6E6B              pushm   r6-r11
  FFF205BA  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF205C0  F457              btst    #7, [r5].b
  FFF205C2  3BA800            bne.w   loc_FFF2066A  ; XREF OUT: 0xFFF2066A:loc_FFF2066A
  FFF205C5  5B11              movu.b  r1, r1
  FFF205C7  3913FF            bsr.w   sub_FFF204DA  ; XREF OUT: 0xFFF204DA:sub_FFF204DA
  FFF205CA  FB52D473F8FF      mov.l   #unk_FFF873D4, r5  ; XREF OUT: 0xFFF873D4:unk_FFF873D4
  FFF205D0  6C41              shll    #4, r1
  FFF205D2  FBB2C1D50000      mov.l   #byte_D5C1, r11  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF205D8  FEC159            movu.b  [r1, r5], r9
  FFF205DB  59B104            movu.b  4[r11], r1
  FFF205DE  FDC396            shll    #3, r9, r6
  FFF205E1  64F1              and     #0Fh, r1
  FFF205E3  EF18              mov.l   r1, r8
  FFF205E5  0594DEFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF205E9  EF1A              mov.l   r1, r10
  FFF205EB  59B704            movu.b  4[r11], r7
  FFF205EE  F5B705            btst    #7, 5[r11].b
  FFF205F1  FCDB22            scgeu.l r2
  FFF205F4  EF81              mov.l   r8, r1
  FFF205F6  0591DEFE          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF205FA  6847              shlr    #4, r7
  FFF205FC  4B16              add     r1, r6
  FFF205FE  FB4215C10000      mov.l   #byte_C115, r4  ; XREF OUT: 0x0000C115:byte_C115
  FFF20604  FE0647            mov.b   r7, [r6, r4]
  FFF20607  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF2060D  5A45B105          movu.b  5B1h[r4], r5
  FFF20611  6105              cmp     #0, r5
  FFF20613  2011              beq.b   loc_FFF20624  ; XREF OUT: 0xFFF20624:loc_FFF20624
  FFF20615  59B504            movu.b  4[r11], r5
  FFF20618  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF2061E  6845              shlr    #4, r5
  FFF20620  CB456409          mov.b   r5, 964h[r4]
loc_FFF20624:
  ; XREF IN: 0xFFF20613(Code_Near_Jump)
  FFF20624  611A              cmp     #1, r10
  FFF20626  15                beq.s   loc_FFF2062B  ; XREF OUT: 0xFFF2062B:loc_FFF2062B
  FFF20627  612A              cmp     #2, r10
  FFF20629  2120              bne.b   loc_FFF20649  ; XREF OUT: 0xFFF20649:loc_FFF20649
loc_FFF2062B:
  ; XREF IN: 0xFFF20626(Code_Near_Jump)
  FFF2062B  FB32ADB5F9FF      mov.l   #unk_FFF9B5AD, r3  ; XREF OUT: 0xFFF9B5AD:unk_FFF9B5AD
  FFF20631  FECA35            movu.b  [r10, r3], r5
  FFF20634  FDC194            shll    #1, r9, r4
  FFF20637  601A              sub     #1, r10
  FFF20639  4758              cmp     r5, r8
  FFF2063B  FCDB31            scne.l  r3
  FFF2063E  FB222DC10000      mov.l   #byte_C12D, r2  ; XREF OUT: 0x0000C12D:byte_C12D
  FFF20644  4BA4              add     r10, r4
  FFF20646  FE0423            mov.b   r3, [r4, r2]
loc_FFF20649:
  ; XREF IN: 0xFFF20629(Code_Near_Jump)
  FFF20649  FB52B4B5F9FF      mov.l   #off_FFF9B5B4, r5  ; XREF OUT: 0xFFF9B5B4:off_FFF9B5B4
  FFF2064F  FEC853            movu.b  [r8, r5], r3
  FFF20652  7553FF            cmp     #-1, r3
  FFF20655  2015              beq.b   loc_FFF2066A  ; XREF OUT: 0xFFF2066A:loc_FFF2066A
  FFF20657  6C29              shll    #2, r9
  FFF20659  F5B705            btst    #7, 5[r11].b
  FFF2065C  FCDB42            scgeu.l r4
  FFF2065F  FB2236C10000      mov.l   #byte_C136, r2  ; XREF OUT: 0x0000C136:byte_C136
  FFF20665  4B39              add     r3, r9
  FFF20667  FE0924            mov.b   r4, [r9, r2]
loc_FFF2066A:
  ; XREF IN: 0xFFF205C2(Code_Near_Jump), 0xFFF20655(Code_Near_Jump)
  FFF2066A  3F6B06            rtsd    #18h, r6-r11
