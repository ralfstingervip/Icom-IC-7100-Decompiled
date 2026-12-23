; ============================================================================
; Function: sub_FFF4AA7D
; Address:  0xFFF4AA7D - 0xFFF4AB39 (size=188 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF47C73 (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF47CF5 (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF47D75 (sub_FFF47C26) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF48627 (sub_FFF48627) [Code_Near_Call]
;   -> 0xFFF483D9 (sub_FFF483D9) [Code_Near_Call]
;   -> 0xFFF1AF11 (sub_FFF1AF11) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF4AA7D:
  ; XREF IN: 0xFFF47C73(Code_Near_Call), 0xFFF47CF5(Code_Near_Call), 0xFFF47D75(Code_Near_Call)
  FFF4AA7D  6E6A              pushm   r6-r10
  FFF4AA7F  60C0              sub     #0Ch, sp
  FFF4AA81  EF29              mov.l   r2, r9
  FFF4AA83  EF1A              mov.l   r1, r10
  FFF4AA85  EF36              mov.l   r3, r6
  FFF4AA87  F819FFFF          mov.w   #-1, [r1]
  FFF4AA8B  3C12FF            mov.b   #-1, 2[r1]
  FFF4AA8E  EF21              mov.l   r2, r1
  FFF4AA90  5B32              movu.b  r3, r2
  FFF4AA92  3995DB            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF4AA95  6216              add     #1, r6
  FFF4AA97  EF18              mov.l   r1, r8
  FFF4AA99  EF91              mov.l   r9, r1
  FFF4AA9B  5B62              movu.b  r6, r2
  FFF4AA9D  398ADB            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF4AAA0  7544FF            mov.l   #-1, r4
  FFF4AAA3  4748              cmp     r4, r8
  FFF4AAA5  3A9100            beq.w   loc_FFF4AB36  ; XREF OUT: 0xFFF4AB36:loc_FFF4AB36
  FFF4AAA8  4741              cmp     r4, r1
  FFF4AAAA  3A8C00            beq.w   loc_FFF4AB36  ; XREF OUT: 0xFFF4AB36:loc_FFF4AB36
  FFF4AAAD  6218              add     #1, r8
  FFF4AAAF  5B87              movu.b  r8, r7
  FFF4AAB1  4717              cmp     r1, r7
  FFF4AAB3  3A8300            beq.w   loc_FFF4AB36  ; XREF OUT: 0xFFF4AB36:loc_FFF4AB36
  FFF4AAB6  6011              sub     #1, r1
  FFF4AAB8  5B16              movu.b  r1, r6
  FFF4AABA  FF0276            sub     r7, r6, r2
  FFF4AABD  FF2897            add     r9, r7, r8
  FFF4AAC0  6212              add     #1, r2
  FFF4AAC2  EF81              mov.l   r8, r1
  FFF4AAC4  6613              mov.l   #1, r3
  FFF4AAC6  5B22              movu.b  r2, r2
  FFF4AAC8  3911D9            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF4AACB  6101              cmp     #0, r1
  FFF4AACD  2169              bne.b   loc_FFF4AB36  ; XREF OUT: 0xFFF4AB36:loc_FFF4AB36
  FFF4AACF  EF73              mov.l   r7, r3
  FFF4AAD1  0A                bra.s   loc_FFF4AADB  ; XREF OUT: 0xFFF4AADB:loc_FFF4AADB
loc_FFF4AAD2:
  ; XREF IN: 0xFFF4AADF(Code_Near_Jump)
  FFF4AAD2  FEC394            movu.b  [r3, r9], r4
  FFF4AAD5  75542E            cmp     #2Eh, r4 ; '.'
  FFF4AAD8  11                beq.s   loc_FFF4AAE1  ; XREF OUT: 0xFFF4AAE1:loc_FFF4AAE1
  FFF4AAD9  6213              add     #1, r3
loc_FFF4AADB:
  ; XREF IN: 0xFFF4AAD1(Code_Near_Jump)
  FFF4AADB  5B33              movu.b  r3, r3
  FFF4AADD  4763              cmp     r6, r3
  FFF4AADF  2BF3              ble.b   loc_FFF4AAD2  ; XREF OUT: 0xFFF4AAD2:loc_FFF4AAD2
loc_FFF4AAE1:
  ; XREF IN: 0xFFF4AAD8(Code_Near_Jump)
  FFF4AAE1  4373              sub     r7, r3
  FFF4AAE3  6163              cmp     #6, r3
  FFF4AAE5  2151              bne.b   loc_FFF4AB36  ; XREF OUT: 0xFFF4AB36:loc_FFF4AB36
  FFF4AAE7  EF82              mov.l   r8, r2
  FFF4AAE9  EF01              mov.l   sp, r1
  FFF4AAEB  6623              mov.l   #2, r3
  FFF4AAED  052404FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF4AAF1  718202            add     #2, r8, r2
  FFF4AAF4  710104            add     #0Ch+var_8, sp, r1
  FFF4AAF7  6623              mov.l   #2, r3
  FFF4AAF9  051804FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF4AAFD  718204            add     #4, r8, r2
  FFF4AB00  710108            add     #0Ch+var_4, sp, r1
  FFF4AB03  6623              mov.l   #2, r3
  FFF4AB05  050C04FD          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF4AB09  5801              movu.b  0Ch+var_C[sp], r1
  FFF4AB0B  755118            cmp     #18h, r1
  FFF4AB0E  2828              bge.b   loc_FFF4AB36  ; XREF OUT: 0xFFF4AB36:loc_FFF4AB36
  FFF4AB10  B105              movu.b  0Ch+var_8[sp], r5
  FFF4AB12  75553C            cmp     #3Ch, r5 ; '<'
  FFF4AB15  2821              bge.b   loc_FFF4AB36  ; XREF OUT: 0xFFF4AB36:loc_FFF4AB36
  FFF4AB17  B205              movu.b  0Ch+var_4[sp], r5
  FFF4AB19  75553C            cmp     #3Ch, r5 ; '<'
  FFF4AB1C  281A              bge.b   loc_FFF4AB36  ; XREF OUT: 0xFFF4AB36:loc_FFF4AB36
  FFF4AB1E  05ABFEFC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF4AB22  C3A1              mov.b   r1, [r10]
  FFF4AB24  B101              movu.b  0Ch+var_8[sp], r1
  FFF4AB26  05A3FEFC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF4AB2A  C7A101            mov.b   r1, 1[r10]
  FFF4AB2D  B201              movu.b  0Ch+var_4[sp], r1
  FFF4AB2F  059AFEFC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF4AB33  C7A102            mov.b   r1, 2[r10]
loc_FFF4AB36:
  ; XREF IN: 0xFFF4AAA5(Code_Near_Jump), 0xFFF4AAAA(Code_Near_Jump), 0xFFF4AAB3(Code_Near_Jump), 0xFFF4AACD(Code_Near_Jump), 0xFFF4AAE5(Code_Near_Jump), 0xFFF4AB0E(Code_Near_Jump), 0xFFF4AB15(Code_Near_Jump), 0xFFF4AB1C(Code_Near_Jump)
  FFF4AB36  3F6A08            rtsd    #20h, r6-r10
