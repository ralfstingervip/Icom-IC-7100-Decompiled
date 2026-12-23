; ============================================================================
; Function: sub_FFF26F4D
; Address:  0xFFF26F4D - 0xFFF26FF4 (size=167 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2704D (sub_FFF26FF4) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF68850 (sub_FFF68850) [Code_Near_Call]
;   -> 0xFFF6881E (sub_FFF6881E) [Code_Near_Call]
; ============================================================================

sub_FFF26F4D:
  ; XREF IN: 0xFFF2704D(Code_Near_Call), 0xFFF848B0(Data_Offset)
  FFF26F4D  6E68              pushm   r6-r8
  FFF26F4F  6040              sub     #4, sp
  FFF26F51  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF26F57  59457E            movu.b  7Eh[r4], r5
  FFF26F5A  6105              cmp     #0, r5
  FFF26F5C  2034              beq.b   loc_FFF26F90  ; XREF OUT: 0xFFF26F90:loc_FFF26F90
  FFF26F5E  6648              mov.l   #4, r8
  FFF26F60  6607              mov.l   #0, r7
  FFF26F62  FB62A2B20000      mov.l   #byte_B2A2, r6  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF26F68  F802A9170000      mov.l   #byte_17A9, 4+var_4[sp]  ; XREF OUT: 0x000017A9:byte_17A9
loc_FFF26F6E:
  ; XREF IN: 0xFFF26F8E(Code_Near_Jump)
  FFF26F6E  FB42A8170000      mov.l   #byte_17A8, r4  ; XREF OUT: 0x000017A8:byte_17A8
  FFF26F74  FEC745            movu.b  [r7, r4], r5
  FFF26F77  6115              cmp     #1, r5
  FFF26F79  210D              bne.b   loc_FFF26F86  ; XREF OUT: 0xFFF26F86:loc_FFF26F86
  FFF26F7B  EC02              mov.l   4+var_4[sp], r2
  FFF26F7D  EF61              mov.l   r6, r1
  FFF26F7F  4B72              add     r7, r2
  FFF26F81  754310            mov.l   #10h, r3
  FFF26F84  7F8F              smovf
loc_FFF26F86:
  ; XREF IN: 0xFFF26F79(Code_Near_Jump)
  FFF26F86  716610            add     #10h, r6, r6
  FFF26F89  717718            add     #18h, r7, r7
  FFF26F8C  6018              sub     #1, r8
  FFF26F8E  21E0              bne.b   loc_FFF26F6E  ; XREF OUT: 0xFFF26F6E:loc_FFF26F6E
loc_FFF26F90:
  ; XREF IN: 0xFFF26F5C(Code_Near_Jump)
  FFF26F90  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF26F96  B94D              movu.w  0Ah[r4], r5
  FFF26F98  61F5              cmp     #0Fh, r5
  FFF26F9A  210E              bne.b   loc_FFF26FA8  ; XREF OUT: 0xFFF26FA8:loc_FFF26FA8
  FFF26F9C  FB32461C0100      mov.l   #byte_11C46, r3  ; XREF OUT: 0x00011C46:byte_11C46
  FFF26FA2  5835              movu.b  [r3], r5
  FFF26FA4  6135              cmp     #3, r5
  FFF26FA6  204B              beq.b   loc_FFF26FF1  ; XREF OUT: 0xFFF26FF1:loc_FFF26FF1
loc_FFF26FA8:
  ; XREF IN: 0xFFF26F9A(Code_Near_Jump)
  FFF26FA8  05A81804          bsr.a   sub_FFF68850  ; XREF OUT: 0xFFF68850:sub_FFF68850
  FFF26FAC  EF16              mov.l   r1, r6
  FFF26FAE  6101              cmp     #0, r1
  FFF26FB0  2041              beq.b   loc_FFF26FF1  ; XREF OUT: 0xFFF26FF1:loc_FFF26FF1
  FFF26FB2  FB32461C0100      mov.l   #byte_11C46, r3  ; XREF OUT: 0x00011C46:byte_11C46
  FFF26FB8  5835              movu.b  [r3], r5
  FFF26FBA  FB22E2B20000      mov.l   #byte_B2E2, r2  ; XREF OUT: 0x0000B2E2:byte_B2E2
  FFF26FC0  6215              add     #1, r5
  FFF26FC2  802D              mov.b   r5, 1[r2]
  FFF26FC4  055A1804          bsr.a   sub_FFF6881E  ; XREF OUT: 0xFFF6881E:sub_FFF6881E
  FFF26FC8  6101              cmp     #0, r1
  FFF26FCA  2027              beq.b   loc_FFF26FF1  ; XREF OUT: 0xFFF26FF1:loc_FFF26FF1
  FFF26FCC  FB32461C0100      mov.l   #byte_11C46, r3  ; XREF OUT: 0x00011C46:byte_11C46
  FFF26FD2  5835              movu.b  [r3], r5
  FFF26FD4  FB22E2B20000      mov.l   #byte_B2E2, r2  ; XREF OUT: 0x0000B2E2:byte_B2E2
  FFF26FDA  6215              add     #1, r5
  FFF26FDC  C325              mov.b   r5, [r2]
  FFF26FDE  6126              cmp     #2, r6
  FFF26FE0  2111              bne.b   loc_FFF26FF1  ; XREF OUT: 0xFFF26FF1:loc_FFF26FF1
  FFF26FE2  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF26FE8  F457              btst    #7, [r5].b
  FFF26FEA  1F                bne.s   loc_FFF26FF1  ; XREF OUT: 0xFFF26FF1:loc_FFF26FF1
  FFF26FEB  3C2100            mov.b   #0, 1[r2]
  FFF26FEE  3F6804            rtsd    #10h, r6-r8
loc_FFF26FF1:
  ; XREF IN: 0xFFF26FA6(Code_Near_Jump), 0xFFF26FB0(Code_Near_Jump), 0xFFF26FCA(Code_Near_Jump), 0xFFF26FE0(Code_Near_Jump), 0xFFF26FEA(Code_Near_Jump)
  FFF26FF1  3F6804            rtsd    #10h, r6-r8
