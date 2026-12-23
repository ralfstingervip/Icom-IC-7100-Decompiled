; ============================================================================
; Function: sub_FFF6CA9C
; Address:  0xFFF6CA9C - 0xFFF6CB3E (size=162 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6FA68 (sub_FFF6F9FF) [Code_Near_Call]
; ============================================================================

sub_FFF6CA9C:
  ; XREF IN: 0xFFF6FA68(Code_Near_Call)
  FFF6CA9C  6E67              pushm   r6-r7
  FFF6CA9E  7100E8            add     #-18h, sp, sp
  FFF6CAA1  E301              mov.l   r1, 18h+var_18[sp]
  FFF6CAA3  7FB8              clrpsw  i
loc_FFF6CAA5:
  ; XREF IN: 0xFFF6CAAA(Code_Near_Jump)
  FFF6CAA5  FD6A05            mvfc    psw, r5
  FFF6CAA8  7D05              btst    #10h, r5
  FFF6CAAA  21FB              bne.b   loc_FFF6CAA5  ; XREF OUT: 0xFFF6CAA5:loc_FFF6CAA5
  FFF6CAAC  FB42B0200100      mov.l   #byte_120B0, r4  ; XREF OUT: 0x000120B0:byte_120B0
  FFF6CAB2  C5400104          mov.b   1[r4], 18h+var_14[sp]
  FFF6CAB6  C44008            mov.b   [r4], 18h+var_10[sp]
  FFF6CAB9  C540030C          mov.b   3[r4], 18h+var_C[sp]
  FFF6CABD  C5400210          mov.b   2[r4], 18h+var_8[sp]
  FFF6CAC1  7FA8              setpsw  i
  FFF6CAC3  6607              mov.l   #0, r7
  FFF6CAC5  9287              mov.w   r7, 18h+var_4[sp]
  FFF6CAC7  EC01              mov.l   18h+var_18[sp], r1
loc_FFF6CAC9:
  ; XREF IN: 0xFFF6CB10(Code_Near_Jump), 0xFFF6CB1E(Code_Near_Jump), 0xFFF6CB22(Code_Near_Jump)
  FFF6CAC9  590F0C            movu.b  18h+var_C[sp], r15
  FFF6CACC  450F04            cmp     18h+var_14[sp], r15
  FFF6CACF  18                bne.s   loc_FFF6CAD7  ; XREF OUT: 0xFFF6CAD7:loc_FFF6CAD7
  FFF6CAD0  B203              movu.b  18h+var_10[sp], r3
  FFF6CAD2  450310            cmp     18h+var_8[sp], r3
  FFF6CAD5  204F              beq.b   loc_FFF6CB24  ; XREF OUT: 0xFFF6CB24:loc_FFF6CB24
loc_FFF6CAD7:
  ; XREF IN: 0xFFF6CACF(Code_Near_Jump)
  FFF6CAD7  5F77              movu.w  r7, r7
  FFF6CAD9  7557F8            cmp     #-8, r7
  FFF6CADC  2A48              bgt.b   loc_FFF6CB24  ; XREF OUT: 0xFFF6CB24:loc_FFF6CB24
  FFF6CADE  B406              movu.b  18h+var_8[sp], r6
  FFF6CAE0  FB22F01C0100      mov.l   #byte_11CF0, r2  ; XREF OUT: 0x00011CF0:byte_11CF0
  FFF6CAE6  EF65              mov.l   r6, r5
  FFF6CAE8  751530            mul     #30h, r5 ; '0'
  FFF6CAEB  4BF5              add     r15, r5
  FFF6CAED  FEC523            movu.b  [r5, r2], r3
  FFF6CAF0  6217              add     #1, r7
  FFF6CAF2  FD2013            mov.b   r3, [r1+]
  FFF6CAF5  9287              mov.w   r7, 18h+var_4[sp]
  FFF6CAF7  61D3              cmp     #0Dh, r3
  FFF6CAF9  210D              bne.b   loc_FFF6CB06  ; XREF OUT: 0xFFF6CB06:loc_FFF6CB06
  FFF6CAFB  66A5              mov.l   #0Ah, r5
  FFF6CAFD  6217              add     #1, r7
  FFF6CAFF  FD2015            mov.b   r5, [r1+]
  FFF6CB02  9287              mov.w   r7, 18h+var_4[sp]
  FFF6CB04  2E0E              bra.b   loc_FFF6CB12  ; XREF OUT: 0xFFF6CB12:loc_FFF6CB12
loc_FFF6CB06:
  ; XREF IN: 0xFFF6CAF9(Code_Near_Jump)
  FFF6CB06  621F              add     #1, r15
  FFF6CB08  C70F0C            mov.b   r15, 18h+var_C[sp]
  FFF6CB0B  5BFF              movu.b  r15, r15
  FFF6CB0D  755F30            cmp     #30h, r15 ; '0'
  FFF6CB10  21B9              bne.b   loc_FFF6CAC9  ; XREF OUT: 0xFFF6CAC9:loc_FFF6CAC9
loc_FFF6CB12:
  ; XREF IN: 0xFFF6CB04(Code_Near_Jump)
  FFF6CB12  6216              add     #1, r6
  FFF6CB14  6605              mov.l   #0, r5
  FFF6CB16  8406              mov.b   r6, 18h+var_8[sp]
  FFF6CB18  5B66              movu.b  r6, r6
  FFF6CB1A  8305              mov.b   r5, 18h+var_C[sp]
  FFF6CB1C  61A6              cmp     #0Ah, r6
  FFF6CB1E  21AB              bne.b   loc_FFF6CAC9  ; XREF OUT: 0xFFF6CAC9:loc_FFF6CAC9
  FFF6CB20  8405              mov.b   r5, 18h+var_8[sp]
  FFF6CB22  2EA7              bra.b   loc_FFF6CAC9  ; XREF OUT: 0xFFF6CAC9:loc_FFF6CAC9
loc_FFF6CB24:
  ; XREF IN: 0xFFF6CAD5(Code_Near_Jump), 0xFFF6CADC(Code_Near_Jump)
  FFF6CB24  E301              mov.l   r1, 18h+var_18[sp]
  FFF6CB26  7FB8              clrpsw  i
loc_FFF6CB28:
  ; XREF IN: 0xFFF6CB2D(Code_Near_Jump)
  FFF6CB28  FD6A05            mvfc    psw, r5
  FFF6CB2B  7D05              btst    #10h, r5
  FFF6CB2D  21FB              bne.b   loc_FFF6CB28  ; XREF OUT: 0xFFF6CB28:loc_FFF6CB28
  FFF6CB2F  C5040C03          mov.b   18h+var_C[sp], 3[r4]
  FFF6CB33  C5041002          mov.b   18h+var_8[sp], 2[r4]
  FFF6CB37  7FA8              setpsw  i
  FFF6CB39  BA81              movu.w  18h+var_4[sp], r1
  FFF6CB3B  3F6708            rtsd    #20h, r6-r7
