; ============================================================================
; Function: sub_FFF15C65
; Address:  0xFFF15C65 - 0xFFF15D3D (size=216 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF15B60 (sub_FFF158E9) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF15D3D (sub_FFF15D3D) [Code_Near_Call]
;   -> 0xFFF15FD6 (sub_FFF15FD6) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF15F59 (sub_FFF15F59) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9ACCD: '1234567890*#ABCD'
; ============================================================================

sub_FFF15C65:
  ; XREF IN: 0xFFF15B60(Code_Near_Call)
  FFF15C65  6E6A              pushm   r6-r10
  FFF15C67  6040              sub     #4, sp
  FFF15C69  FBA2E0050000      mov.l   #byte_5E0, r10  ; XREF OUT: 0x000005E0:byte_5E0
  FFF15C6F  59A511            movu.b  11h[r10], r5
  FFF15C72  59A313            movu.b  13h[r10], r3
  FFF15C75  751560            mul     #60h, r5 ; '`'
  FFF15C78  6C33              shll    #3, r3
  FFF15C7A  FB62FCEAF7FF      mov.l   #unk_FFF7EAFC, r6  ; XREF OUT: 0xFFF7EAFC:unk_FFF7EAFC
  FFF15C80  4B35              add     r3, r5
  FFF15C82  4B56              add     r5, r6
  FFF15C84  59A504            movu.b  4[r10], r5
  FFF15C87  ECA4              mov.l   [r10], r4
  FFF15C89  6629              mov.l   #2, r9
  FFF15C8B  FF2845            add     r4, r5, r8
  FFF15C8E  59A506            movu.b  6[r10], r5
  FFF15C91  B069              movu.b  1[r6], r1
  FFF15C93  5867              movu.b  [r6], r7
  FFF15C95  6018              sub     #1, r8
  FFF15C97  6105              cmp     #0, r5
  FFF15C99  1E                bne.s   loc_FFF15C9F  ; XREF OUT: 0xFFF15C9F:loc_FFF15C9F
  FFF15C9A  F9A41600          mov.b   #0, 16h[r10]
  FFF15C9E  0E                bra.s   loc_FFF15CA4  ; XREF OUT: 0xFFF15CA4:loc_FFF15CA4
loc_FFF15C9F:
  ; XREF IN: 0xFFF15C99(Code_Near_Jump)
  FFF15C9F  EF72              mov.l   r7, r2
  FFF15CA1  399C00            bsr.w   sub_FFF15D3D  ; XREF OUT: 0xFFF15D3D:sub_FFF15D3D
loc_FFF15CA4:
  ; XREF IN: 0xFFF15C9E(Code_Near_Jump)
  FFF15CA4  59A511            movu.b  11h[r10], r5
  FFF15CA7  61F5              cmp     #0Fh, r5
  FFF15CA9  210F              bne.b   loc_FFF15CB8  ; XREF OUT: 0xFFF15CB8:loc_FFF15CB8
  FFF15CAB  FB52CDACF9FF      mov.l   #a1234567890Abcd, r5; "1234567890*#ABCD"  ; XREF OUT: 0xFFF9ACCD:a1234567890Abcd
  FFF15CB1  49A513            add     13h[r10], r5
  FFF15CB4  C050              mov.b   [r5], 4+var_4[sp]
  FFF15CB6  2E12              bra.b   loc_FFF15CC8  ; XREF OUT: 0xFFF15CC8:loc_FFF15CC8
loc_FFF15CB8:
  ; XREF IN: 0xFFF15CA9(Code_Near_Jump)
  FFF15CB8  6613              mov.l   #1, r3
  FFF15CBA  6107              cmp     #0, r7
  FFF15CBC  13                beq.s   loc_FFF15CBF  ; XREF OUT: 0xFFF15CBF:loc_FFF15CBF
  FFF15CBD  6623              mov.l   #2, r3
loc_FFF15CBF:
  ; XREF IN: 0xFFF15CBC(Code_Near_Jump)
  FFF15CBF  A86A              mov.l   4[r6], r2
  FFF15CC1  EF01              mov.l   sp, r1
  FFF15CC3  49A216            add     16h[r10], r2
  FFF15CC6  7F8F              smovf
loc_FFF15CC8:
  ; XREF IN: 0xFFF15CB6(Code_Near_Jump)
  FFF15CC8  59A506            movu.b  6[r10], r5
  FFF15CCB  6105              cmp     #0, r5
  FFF15CCD  2012              beq.b   loc_FFF15CDF  ; XREF OUT: 0xFFF15CDF:loc_FFF15CDF
  FFF15CCF  EF01              mov.l   sp, r1
  FFF15CD1  EF72              mov.l   r7, r2
  FFF15CD3  390303            bsr.w   sub_FFF15FD6  ; XREF OUT: 0xFFF15FD6:sub_FFF15FD6
  FFF15CD6  6601              mov.l   #0, r1
  FFF15CD8  39AFE8            bsr.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF15CDB  6619              mov.l   #1, r9
  FFF15CDD  2E53              bra.b   loc_FFF15D30  ; XREF OUT: 0xFFF15D30:loc_FFF15D30
loc_FFF15CDF:
  ; XREF IN: 0xFFF15CCD(Code_Near_Jump)
  FFF15CDF  6107              cmp     #0, r7
  FFF15CE1  2010              beq.b   loc_FFF15CF1  ; XREF OUT: 0xFFF15CF1:loc_FFF15CF1
  FFF15CE3  6117              cmp     #1, r7
  FFF15CE5  214B              bne.b   loc_FFF15D30  ; XREF OUT: 0xFFF15D30:loc_FFF15D30
  FFF15CE7  59A204            movu.b  4[r10], r2
  FFF15CEA  6012              sub     #1, r2
  FFF15CEC  45A205            cmp     5[r10], r2
  FFF15CEF  2041              beq.b   loc_FFF15D30  ; XREF OUT: 0xFFF15D30:loc_FFF15D30
loc_FFF15CF1:
  ; XREF IN: 0xFFF15CE1(Code_Near_Jump)
  FFF15CF1  6117              cmp     #1, r7
  FFF15CF3  2127              bne.b   loc_FFF15D1A  ; XREF OUT: 0xFFF15D1A:loc_FFF15D1A
  FFF15CF5  FD3C84            movu.b  [-r8], r4
  FFF15CF8  755420            cmp     #20h, r4 ; ' '
  FFF15CFB  210C              bne.b   loc_FFF15D07  ; XREF OUT: 0xFFF15D07:loc_FFF15D07
  FFF15CFD  59A304            movu.b  4[r10], r3
  FFF15D00  6013              sub     #1, r3
  FFF15D02  45A305            cmp     5[r10], r3
  FFF15D05  2115              bne.b   loc_FFF15D1A  ; XREF OUT: 0xFFF15D1A:loc_FFF15D1A
loc_FFF15D07:
  ; XREF IN: 0xFFF15CFB(Code_Near_Jump)
  FFF15D07  5805              movu.b  4+var_4[sp], r5
  FFF15D09  755581            cmp     #-7Fh, r5
  FFF15D0C  2124              bne.b   loc_FFF15D30  ; XREF OUT: 0xFFF15D30:loc_FFF15D30
  FFF15D0E  B00D              movu.b  4+var_3[sp], r5
  FFF15D10  755540            cmp     #40h, r5 ; '@'
  FFF15D13  211D              bne.b   loc_FFF15D30  ; XREF OUT: 0xFFF15D30:loc_FFF15D30
  FFF15D15  F80420            mov.b   #20h, 4+var_4[sp] ; ' '
  FFF15D18  6607              mov.l   #0, r7
loc_FFF15D1A:
  ; XREF IN: 0xFFF15CF3(Code_Near_Jump), 0xFFF15D05(Code_Near_Jump)
  FFF15D1A  EF01              mov.l   sp, r1
  FFF15D1C  EF72              mov.l   r7, r2
  FFF15D1E  393B02            bsr.w   sub_FFF15F59  ; XREF OUT: 0xFFF15F59:sub_FFF15F59
  FFF15D21  6101              cmp     #0, r1
  FFF15D23  210D              bne.b   loc_FFF15D30  ; XREF OUT: 0xFFF15D30:loc_FFF15D30
  FFF15D25  6601              mov.l   #0, r1
  FFF15D27  3960E8            bsr.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF15D2A  F9A40601          mov.b   #1, 6[r10]
  FFF15D2E  6609              mov.l   #0, r9
loc_FFF15D30:
  ; XREF IN: 0xFFF15CDD(Code_Near_Jump), 0xFFF15CE5(Code_Near_Jump), 0xFFF15CEF(Code_Near_Jump), 0xFFF15D0C(Code_Near_Jump), 0xFFF15D13(Code_Near_Jump), 0xFFF15D23(Code_Near_Jump)
  FFF15D30  C5AA1117          mov.b   11h[r10], 17h[r10]
  FFF15D34  F9A40800          mov.b   #0, 8[r10]
  FFF15D38  EF91              mov.l   r9, r1
  FFF15D3A  3F6A06            rtsd    #18h, r6-r10
