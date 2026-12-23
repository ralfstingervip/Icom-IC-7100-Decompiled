; ============================================================================
; Function: sub_FFF06567
; Address:  0xFFF06567 - 0xFFF0661A (size=179 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF06665 (sub_FFF0661A) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF126F2 (sub_FFF126F2) [Code_Near_Call]
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
;   -> 0xFFFFC226 (sub_FFFFC226) [Code_Near_Call]
;   -> 0xFFFFC3B9 (sub_FFFFC3B9) [Code_Near_Call]
;   -> 0xFFF0644B (sub_FFF0644B) [Code_Near_Call]
; ============================================================================

sub_FFF06567:
  ; XREF IN: 0xFFF06665(Code_Near_Call)
  FFF06567  6E6D              pushm   r6-r13
  FFF06569  7100F0            add     #-10h, sp, sp
  FFF0656C  6608              mov.l   #0, r8
  FFF0656E  D308              mov.w   r8, 10h+var_10[sp]
  FFF06570  D70802            mov.w   r8, 10h+var_C[sp]
  FFF06573  C70808            mov.b   r8, 10h+var_8[sp]
  FFF06576  EF29              mov.l   r2, r9
  FFF06578  EF1A              mov.l   r1, r10
  FFF0657A  0578C100          bsr.a   sub_FFF126F2  ; XREF OUT: 0xFFF126F2:sub_FFF126F2
  FFF0657E  EF87              mov.l   r8, r7
  FFF06580  6101              cmp     #0, r1
  FFF06582  200E              beq.b   loc_FFF06590  ; XREF OUT: 0xFFF06590:loc_FFF06590
  FFF06584  7541FF            mov.l   #-1, r1
  FFF06587  05F95C0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF0658B  6626              mov.l   #2, r6
  FFF0658D  388800            bra.w   loc_FFF06615  ; XREF OUT: 0xFFF06615:loc_FFF06615
loc_FFF06590:
  ; XREF IN: 0xFFF06582(Code_Near_Jump)
  FFF06590  7541AA            mov.l   #-56h, r1
  FFF06593  FBD2C1D60000      mov.l   #byte_D6C1, r13  ; XREF OUT: 0x0000D6C1:byte_D6C1
  FFF06599  05E75C0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF0659D  71DBFF            add     #-1, r13, r11
  FFF065A0  EF0C              mov.l   sp, r12
loc_FFF065A2:
  ; XREF IN: 0xFFF065AB(Code_Near_Jump), 0xFFF065C3(Code_Near_Jump), 0xFFF065CE(Code_Near_Jump), 0xFFF065ED(Code_Near_Jump), 0xFFF065F5(Code_Near_Jump), 0xFFF06601(Code_Near_Jump), 0xFFF06613(Code_Near_Jump)
  FFF065A2  71010C            add     #10h+var_4, sp, r1
  FFF065A5  05815C0F          bsr.a   sub_FFFFC226  ; XREF OUT: 0xFFFFC226:sub_FFFFC226
  FFF065A9  6101              cmp     #0, r1
  FFF065AB  21F7              bne.b   loc_FFF065A2  ; XREF OUT: 0xFFF065A2:loc_FFF065A2
  FFF065AD  B301              movu.b  10h+var_4[sp], r1
  FFF065AF  EFA2              mov.l   r10, r2
  FFF065B1  EF93              mov.l   r9, r3
  FFF065B3  05065E0F          bsr.a   sub_FFFFC3B9  ; XREF OUT: 0xFFFFC3B9:sub_FFFFC3B9
  FFF065B7  EF14              mov.l   r1, r4
  FFF065B9  8301              mov.b   r1, 10h+var_4[sp]
  FFF065BB  7551FE            cmp     #-2, r1
  FFF065BE  1F                bne.s   loc_FFF065C5  ; XREF OUT: 0xFFF065C5:loc_FFF065C5
  FFF065BF  6617              mov.l   #1, r7
  FFF065C1  6608              mov.l   #0, r8
  FFF065C3  2EDF              bra.b   loc_FFF065A2  ; XREF OUT: 0xFFF065A2:loc_FFF065A2
loc_FFF065C5:
  ; XREF IN: 0xFFF065BE(Code_Near_Jump)
  FFF065C5  7551FD            cmp     #-3, r1
  FFF065C8  2127              bne.b   loc_FFF065EF  ; XREF OUT: 0xFFF065EF:loc_FFF065EF
  FFF065CA  5F77              movu.w  r7, r7
  FFF065CC  6117              cmp     #1, r7
  FFF065CE  2BD4              ble.b   loc_FFF065A2  ; XREF OUT: 0xFFF065A2:loc_FFF065A2
  FFF065D0  710F08            add     #10h+var_8, sp, r15
  FFF065D3  7EAF              push.l  r15
  FFF065D5  EF72              mov.l   r7, r2
  FFF065D7  EFD1              mov.l   r13, r1
  FFF065D9  EFC3              mov.l   r12, r3
  FFF065DB  710408            add     #14h+var_C, sp, r4
  FFF065DE  396DFE            bsr.w   sub_FFF0644B  ; XREF OUT: 0xFFF0644B:sub_FFF0644B
  FFF065E1  6240              add     #4, sp
  FFF065E3  EF16              mov.l   r1, r6
  FFF065E5  6617              mov.l   #1, r7
  FFF065E7  6608              mov.l   #0, r8
  FFF065E9  6101              cmp     #0, r1
  FFF065EB  212A              bne.b   loc_FFF06615  ; XREF OUT: 0xFFF06615:loc_FFF06615
  FFF065ED  2EB5              bra.b   loc_FFF065A2  ; XREF OUT: 0xFFF065A2:loc_FFF065A2
loc_FFF065EF:
  ; XREF IN: 0xFFF065C8(Code_Near_Jump)
  FFF065EF  7551FF            cmp     #-1, r1
  FFF065F2  1D                bne.s   loc_FFF065F7  ; XREF OUT: 0xFFF065F7:loc_FFF065F7
  FFF065F3  6618              mov.l   #1, r8
  FFF065F5  2EAD              bra.b   loc_FFF065A2  ; XREF OUT: 0xFFF065A2:loc_FFF065A2
loc_FFF065F7:
  ; XREF IN: 0xFFF065F2(Code_Near_Jump)
  FFF065F7  5F77              movu.w  r7, r7
  FFF065F9  76070401          cmp     #104h, r7
  FFF065FD  2B06              ble.b   loc_FFF06603  ; XREF OUT: 0xFFF06603:loc_FFF06603
  FFF065FF  6617              mov.l   #1, r7
  FFF06601  2EA1              bra.b   loc_FFF065A2  ; XREF OUT: 0xFFF065A2:loc_FFF065A2
loc_FFF06603:
  ; XREF IN: 0xFFF065FD(Code_Near_Jump)
  FFF06603  6108              cmp     #0, r8
  FFF06605  17                beq.s   loc_FFF0660C  ; XREF OUT: 0xFFF0660C:loc_FFF0660C
  FFF06606  7634F000          or      #0F0h, r4
  FFF0660A  8304              mov.b   r4, 10h+var_4[sp]
loc_FFF0660C:
  ; XREF IN: 0xFFF06605(Code_Near_Jump)
  FFF0660C  FE07B4            mov.b   r4, [r7, r11]
  FFF0660F  6217              add     #1, r7
  FFF06611  6608              mov.l   #0, r8
  FFF06613  2E8F              bra.b   loc_FFF065A2  ; XREF OUT: 0xFFF065A2:loc_FFF065A2
loc_FFF06615:
  ; XREF IN: 0xFFF0658D(Code_Near_Jump), 0xFFF065EB(Code_Near_Jump)
  FFF06615  EF61              mov.l   r6, r1
  FFF06617  3F6D0C            rtsd    #30h, r6-r13
