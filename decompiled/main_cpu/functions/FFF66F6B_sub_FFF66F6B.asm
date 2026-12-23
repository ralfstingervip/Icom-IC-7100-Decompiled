; ============================================================================
; Function: sub_FFF66F6B
; Address:  0xFFF66F6B - 0xFFF670A6 (size=315 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67452 (sub_FFF67380) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF669B8 (sub_FFF669B8) [Code_Near_Call]
;   -> 0xFFF66A3C (sub_FFF66A3C) [Code_Near_Call]
;   -> 0xFFF66A54 (sub_FFF66A54) [Code_Near_Call]
;   -> 0xFFF66AC4 (sub_FFF66AC4) [Code_Near_Call]
;   -> 0xFFF669EB (sub_FFF669EB) [Code_Near_Call]
;   -> 0xFFF66955 (sub_FFF66955) [Code_Near_Call]
;   -> 0xFFF65DE6 (sub_FFF65DE6) [Code_Near_Call]
;   -> 0xFFF65E99 (sub_FFF65E99) [Code_Near_Call]
;   -> 0xFFF62FAB (sub_FFF62FAB) [Code_Near_Call]
;   -> 0xFFF6B9D2 (sub_FFF6B9D2) [Code_Near_Call]
;   -> 0xFFF6690C (sub_FFF6690C) [Code_Near_Call]
; ============================================================================

sub_FFF66F6B:
  ; XREF IN: 0xFFF67452(Code_Near_Call)
  FFF66F6B  6E6A              pushm   r6-r10
  FFF66F6D  7100D4            add     #-2Ch, sp, sp
  FFF66F70  5F16              movu.w  r1, r6
  FFF66F72  05B7C1FF          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF66F76  6101              cmp     #0, r1
  FFF66F78  2B05              ble.b   loc_FFF66F7D  ; XREF OUT: 0xFFF66F7D:loc_FFF66F7D
  FFF66F7A  382901            bra.w   loc_FFF670A3  ; XREF OUT: 0xFFF670A3:loc_FFF670A3
loc_FFF66F7D:
  ; XREF IN: 0xFFF66F78(Code_Near_Jump)
  FFF66F7D  FB32BAEB0107      mov.l   #701EBBAh, r3
  FFF66F83  73346C0202        add     #2026Ch, r3, r4
  FFF66F88  5C45              movu.w  [r4], r5
  FFF66F8A  FBF226EE0307      mov.l   #703EE26h, r15
  FFF66F90  5CF4              movu.w  [r15], r4
  FFF66F92  7615A400          mul     #0A4h, r5
  FFF66F96  4B53              add     r5, r3
  FFF66F98  EF45              mov.l   r4, r5
  FFF66F9A  FB22BAEB0107      mov.l   #701EBBAh, r2
  FFF66FA0  7615A400          mul     #0A4h, r5
  FFF66FA4  593901            movu.b  1[r3], r9
  FFF66FA7  FEC523            movu.b  [r5, r2], r3
  FFF66FAA  7C13              btst    #1, r3
  FFF66FAC  2013              beq.b   loc_FFF66FBF  ; XREF OUT: 0xFFF66FBF:loc_FFF66FBF
  FFF66FAE  6214              add     #1, r4
  FFF66FB0  D3F4              mov.w   r4, [r15]
  FFF66FB2  5F44              movu.w  r4, r4
  FFF66FB4  76042303          cmp     #323h, r4
  FFF66FB8  2129              bne.b   loc_FFF66FE1  ; XREF OUT: 0xFFF66FE1:loc_FFF66FE1
  FFF66FBA  F8F500            mov.w   #0, [r15]
  FFF66FBD  2E24              bra.b   loc_FFF66FE1  ; XREF OUT: 0xFFF66FE1:loc_FFF66FE1
loc_FFF66FBF:
  ; XREF IN: 0xFFF66FAC(Code_Near_Jump)
  FFF66FBF  EF91              mov.l   r9, r1
  FFF66FC1  39F7F9            bsr.w   sub_FFF669B8  ; XREF OUT: 0xFFF669B8:sub_FFF669B8
  FFF66FC4  6101              cmp     #0, r1
  FFF66FC6  2123              bne.b   loc_FFF66FE9  ; XREF OUT: 0xFFF66FE9:loc_FFF66FE9
  FFF66FC8  3974FA            bsr.w   sub_FFF66A3C  ; XREF OUT: 0xFFF66A3C:sub_FFF66A3C
  FFF66FCB  6101              cmp     #0, r1
  FFF66FCD  210D              bne.b   loc_FFF66FDA  ; XREF OUT: 0xFFF66FDA:loc_FFF66FDA
  FFF66FCF  FBF226EE0307      mov.l   #703EE26h, r15
  FFF66FD5  D3F6              mov.w   r6, [r15]
  FFF66FD7  3F6A10            rtsd    #40h, r6-r10 ; '@'
loc_FFF66FDA:
  ; XREF IN: 0xFFF66FCD(Code_Near_Jump)
  FFF66FDA  EF62              mov.l   r6, r2
  FFF66FDC  EF91              mov.l   r9, r1
  FFF66FDE  3976FA            bsr.w   sub_FFF66A54  ; XREF OUT: 0xFFF66A54:sub_FFF66A54
loc_FFF66FE1:
  ; XREF IN: 0xFFF66FB8(Code_Near_Jump), 0xFFF66FBD(Code_Near_Jump)
  FFF66FE1  EF61              mov.l   r6, r1
  FFF66FE3  39E1FA            bsr.w   sub_FFF66AC4  ; XREF OUT: 0xFFF66AC4:sub_FFF66AC4
  FFF66FE6  3F6A10            rtsd    #40h, r6-r10 ; '@'
loc_FFF66FE9:
  ; XREF IN: 0xFFF66FC6(Code_Near_Jump)
  FFF66FE9  EF91              mov.l   r9, r1
  FFF66FEB  3900FA            bsr.w   sub_FFF669EB  ; XREF OUT: 0xFFF669EB:sub_FFF669EB
  FFF66FEE  B095              movu.b  2[r1], r5
  FFF66FF0  EF18              mov.l   r1, r8
  FFF66FF2  6105              cmp     #0, r5
  FFF66FF4  3A9700            beq.w   loc_FFF6708B  ; XREF OUT: 0xFFF6708B:loc_FFF6708B
  FFF66FF7  FB2249F2F9FF      mov.l   #unk_FFF9F249, r2  ; XREF OUT: 0xFFF9F249:unk_FFF9F249
  FFF66FFD  EF01              mov.l   sp, r1
  FFF66FFF  754318            mov.l   #18h, r3
  FFF67002  7F8F              smovf
  FFF67004  3E0600            mov.l   #0, 2Ch+var_14[sp]
  FFF67007  EF91              mov.l   r9, r1
  FFF67009  FBA2F41A0100      mov.l   #byte_11AF4, r10  ; XREF OUT: 0x00011AF4:byte_11AF4
  FFF6700F  3946F9            bsr.w   sub_FFF66955  ; XREF OUT: 0xFFF66955:sub_FFF66955
  FFF67012  EFA1              mov.l   r10, r1
  FFF67014  EF82              mov.l   r8, r2
  FFF67016  39D0ED            bsr.w   sub_FFF65DE6  ; XREF OUT: 0xFFF65DE6:sub_FFF65DE6
  FFF67019  598301            movu.b  1[r8], r3
  FFF6701C  EFA2              mov.l   r10, r2
  FFF6701E  710118            add     #2Ch+var_14, sp, r1
  FFF67021  FDC336            shll    #3, r3, r6
  FFF67024  3975EE            bsr.w   sub_FFF65E99  ; XREF OUT: 0xFFF65E99:sub_FFF65E99
  FFF67027  4B06              add     sp, r6
  FFF67029  EF17              mov.l   r1, r7
  FFF6702B  6040              sub     #4, sp
  FFF6702D  C16005            mov.b   5[r6], 30h+var_30[sp]
  FFF67030  EC62              mov.l   [r6], r2
  FFF67032  A98B              mov.l   30h+var_14[sp], r3
  FFF67034  EFA1              mov.l   r10, r1
  FFF67036  EF74              mov.l   r7, r4
  FFF67038  0573BFFF          bsr.a   sub_FFF62FAB  ; XREF OUT: 0xFFF62FAB:sub_FFF62FAB
  FFF6703C  6240              add     #4, sp
  FFF6703E  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF67044  F84401            mov.b   #1, [r4]
  FFF67047  C74903            mov.b   r9, 3[r4]
  FFF6704A  6605              mov.l   #0, r5
  FFF6704C  FB421E1C0100      mov.l   #byte_11C1E, r4  ; XREF OUT: 0x00011C1E:byte_11C1E
  FFF67052  C345              mov.b   r5, [r4]
  FFF67054  FB42801E0000      mov.l   #byte_1E80, r4  ; XREF OUT: 0x00001E80:byte_1E80
  FFF6705A  A145              mov.l   r5, 10h[r4]
  FFF6705C  3CC401            mov.b   #1, 14h[r4]
  FFF6705F  598501            movu.b  1[r8], r5
  FFF67062  6105              cmp     #0, r5
  FFF67064  213F              bne.b   loc_FFF670A3  ; XREF OUT: 0xFFF670A3:loc_FFF670A3
  FFF67066  B165              movu.b  4[r6], r5
  FFF67068  FB22F51A0100      mov.l   #byte_11AF5, r2  ; XREF OUT: 0x00011AF5:byte_11AF5
  FFF6706E  6215              add     #1, r5
  FFF67070  4B75              add     r7, r5
  FFF67072  71011C            add     #2Ch+var_10, sp, r1
  FFF67075  4B52              add     r5, r2
  FFF67077  66F3              mov.l   #0Fh, r3
  FFF67079  7F8F              smovf
  FFF6707B  F9042B00          mov.b   #0, 2Ch+var_1[sp]
  FFF6707F  A981              mov.l   2Ch+var_14[sp], r1
  FFF67081  71021C            add     #2Ch+var_10, sp, r2
  FFF67084  054E4900          bsr.a   sub_FFF6B9D2  ; XREF OUT: 0xFFF6B9D2:sub_FFF6B9D2
  FFF67088  3F6A10            rtsd    #40h, r6-r10 ; '@'
loc_FFF6708B:
  ; XREF IN: 0xFFF66FF4(Code_Near_Jump)
  FFF6708B  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF67091  5845              movu.b  [r4], r5
  FFF67093  6105              cmp     #0, r5
  FFF67095  200E              beq.b   loc_FFF670A3  ; XREF OUT: 0xFFF670A3:loc_FFF670A3
  FFF67097  EF62              mov.l   r6, r2
  FFF67099  EF91              mov.l   r9, r1
  FFF6709B  39B9F9            bsr.w   sub_FFF66A54  ; XREF OUT: 0xFFF66A54:sub_FFF66A54
  FFF6709E  EF91              mov.l   r9, r1
  FFF670A0  396CF8            bsr.w   sub_FFF6690C  ; XREF OUT: 0xFFF6690C:sub_FFF6690C
loc_FFF670A3:
  ; XREF IN: 0xFFF66F7A(Code_Near_Jump), 0xFFF67064(Code_Near_Jump), 0xFFF67095(Code_Near_Jump)
  FFF670A3  3F6A10            rtsd    #40h, r6-r10
