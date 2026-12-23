; ============================================================================
; Function: sub_FFF5EF90
; Address:  0xFFF5EF90 - 0xFFF5F01A (size=138 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F2DB (sub_FFF5F2D9) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF616CE (sub_FFF616CE) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF6162E (sub_FFF6162E) [Code_Near_Call]
;   -> 0xFFF5E522 (sub_FFF5E522) [Code_Near_Call]
; ============================================================================

sub_FFF5EF90:
  ; XREF IN: 0xFFF5F2DB(Code_Near_Call)
  FFF5EF90  7100E4            add     #-1Ch, sp, sp
  FFF5EF93  FB5265F0F9FF      mov.l   #unk_FFF9F065, r5  ; XREF OUT: 0xFFF9F065:unk_FFF9F065
  FFF5EF99  C050              mov.b   [r5], 1Ch+var_1C[sp]
  FFF5EF9B  FB4245F0F9FF      mov.l   #aSd0_2, r4; "sd0"  ; XREF OUT: 0xFFF9F045:aSd0_2
  FFF5EFA1  E44001            mov.l   [r4], 1Ch+var_18[sp]
  FFF5EFA4  FB42A4170000      mov.l   #byte_17A4, r4  ; XREF OUT: 0x000017A4:byte_17A4
  FFF5EFAA  EC45              mov.l   [r4], r5
  FFF5EFAC  6105              cmp     #0, r5
  FFF5EFAE  2B25              ble.b   loc_FFF5EFD3  ; XREF OUT: 0xFFF5EFD3:loc_FFF5EFD3
  FFF5EFB0  71040C            add     #1Ch+var_10, sp, r4
  FFF5EFB3  710310            add     #1Ch+var_C, sp, r3
  FFF5EFB6  710214            add     #1Ch+var_8, sp, r2
  FFF5EFB9  710104            add     #1Ch+var_18, sp, r1
  FFF5EFBC  391227            bsr.w   sub_FFF616CE  ; XREF OUT: 0xFFF616CE:sub_FFF616CE
  FFF5EFBF  754244            mov.l   #44h, r2 ; 'D'
  FFF5EFC2  399CDF            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5EFC5  6101              cmp     #0, r1
  FFF5EFC7  210C              bne.b   loc_FFF5EFD3  ; XREF OUT: 0xFFF5EFD3:loc_FFF5EFD3
  FFF5EFC9  A88D              mov.l   1Ch+var_10[sp], r5
  FFF5EFCB  6105              cmp     #0, r5
  FFF5EFCD  1E                bne.s   loc_FFF5EFD3  ; XREF OUT: 0xFFF5EFD3:loc_FFF5EFD3
  FFF5EFCE  FB56EE            mov.l   #-12h, r5
  FFF5EFD1  2E45              bra.b   loc_FFF5F016  ; XREF OUT: 0xFFF5F016:loc_FFF5F016
loc_FFF5EFD3:
  ; XREF IN: 0xFFF5EFAE(Code_Near_Jump), 0xFFF5EFC7(Code_Near_Jump), 0xFFF5EFCD(Code_Near_Jump)
  FFF5EFD3  EF03              mov.l   sp, r3
  FFF5EFD5  710104            add     #1Ch+var_18, sp, r1
  FFF5EFD8  6632              mov.l   #3, r2
  FFF5EFDA  395426            bsr.w   sub_FFF6162E  ; XREF OUT: 0xFFF6162E:sub_FFF6162E
  FFF5EFDD  FBF224160100      mov.l   #byte_11624, r15  ; XREF OUT: 0x00011624:byte_11624
  FFF5EFE3  C3F1              mov.b   r1, [r15]
  FFF5EFE5  754244            mov.l   #44h, r2 ; 'D'
  FFF5EFE8  3976DF            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5EFEB  FB3250140000      mov.l   #byte_1450, r3  ; XREF OUT: 0x00001450:byte_1450
  FFF5EFF1  FBF224160100      mov.l   #byte_11624, r15  ; XREF OUT: 0x00011624:byte_11624
  FFF5EFF7  EF15              mov.l   r1, r5
  FFF5EFF9  F83AFF00          mov.l   #0FFh, [r3]
  FFF5EFFD  F8F400            mov.b   #0, [r15]
  FFF5F000  6101              cmp     #0, r1
  FFF5F002  2114              bne.b   loc_FFF5F016  ; XREF OUT: 0xFFF5F016:loc_FFF5F016
  FFF5F004  FB5207CEF9FF      mov.l   #(aNenwsesw+8), r5; ""  ; XREF OUT: 0xFFF9CE07
  FFF5F00A  B05A              movu.b  1[r5], r2
  FFF5F00C  710118            add     #1Ch+var_4, sp, r1
  FFF5F00F  6613              mov.l   #1, r3
  FFF5F011  3911F5            bsr.w   sub_FFF5E522  ; XREF OUT: 0xFFF5E522:sub_FFF5E522
  FFF5F014  EF15              mov.l   r1, r5
loc_FFF5F016:
  ; XREF IN: 0xFFF5EFD1(Code_Near_Jump), 0xFFF5F002(Code_Near_Jump)
  FFF5F016  EF51              mov.l   r5, r1
  FFF5F018  6707              rtsd    #7
