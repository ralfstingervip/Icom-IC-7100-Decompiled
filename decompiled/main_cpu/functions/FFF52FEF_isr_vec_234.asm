; ============================================================================
; Function: isr_vec_234
; Address:  0xFFF52FEF - 0xFFF52FF7 (size=138 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF003A8 (non-func) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF52E7D (isr_vec_238) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF52FEF..0xFFF52FF7 ---
isr_vec_234:
  ; XREF IN: 0xFFF003A8(Code_Near_Jump)
  FFF52FEF  FB1E688208        mov.l   #SCI5_BASE, r1  ; XREF OUT: 0x00088268:SCI5_BASE
  FFF52FF4  3889FE            bra.w   loc_FFF52E7D  ; XREF OUT: 0xFFF52E7D:loc_FFF52E7D
; --- Chunk 0xFFF52E7D..0xFFF52EFF ---
loc_FFF52E7D:
  ; XREF IN: 0xFFF52FB0(Code_Near_Jump), 0xFFF52FF4(Code_Near_Jump)
  FFF52E7D  7100F0            add     #-10h, sp, sp
  FFF52E80  FB2E688208        mov.l   #SCI5_BASE, r2  ; XREF OUT: 0x00088268:SCI5_BASE
  FFF52E85  E301              mov.l   r1, 10h+var_10[sp]
  FFF52E87  C5100504          mov.b   5[r1], 10h+var_C[sp]
  FFF52E8B  4721              cmp     r2, r1
  FFF52E8D  2137              bne.b   loc_FFF52EC4  ; XREF OUT: 0xFFF52EC4:loc_FFF52EC4
  FFF52E8F  FD6A03            mvfc    psw, r3
  FFF52E92  6604              mov.l   #0, r4
  FFF52E94  7D03              btst    #10h, r3
  FFF52E96  13                beq.s   loc_FFF52E99  ; XREF OUT: 0xFFF52E99:loc_FFF52E99
  FFF52E97  6614              mov.l   #1, r4
loc_FFF52E99:
  ; XREF IN: 0xFFF52E96(Code_Near_Jump)
  FFF52E99  8204              mov.b   r4, 10h+var_8[sp]
  FFF52E9B  7FB8              clrpsw  i
loc_FFF52E9D:
  ; XREF IN: 0xFFF52EA2(Code_Near_Jump)
  FFF52E9D  FD6A05            mvfc    psw, r5
  FFF52EA0  7D05              btst    #10h, r5
  FFF52EA2  21FB              bne.b   loc_FFF52E9D  ; XREF OUT: 0xFFF52E9D:loc_FFF52E9D
  FFF52EA4  B125              movu.b  4[r2], r5
  FFF52EA6  FD74C538          tst     #38h, r5 ; '8'
  FFF52EAA  2012              beq.b   loc_FFF52EBC  ; XREF OUT: 0xFFF52EBC:loc_FFF52EBC
  FFF52EAC  B125              movu.b  4[r2], r5
  FFF52EAE  7625C700          and     #0C7h, r5
  FFF52EB2  8125              mov.b   r5, 4[r2]
loc_FFF52EB4:
  ; XREF IN: 0xFFF52EBA(Code_Near_Jump)
  FFF52EB4  B125              movu.b  4[r2], r5
  FFF52EB6  FD74C538          tst     #38h, r5 ; '8'
  FFF52EBA  21FA              bne.b   loc_FFF52EB4  ; XREF OUT: 0xFFF52EB4:loc_FFF52EB4
loc_FFF52EBC:
  ; XREF IN: 0xFFF52EAA(Code_Near_Jump)
  FFF52EBC  B205              movu.b  10h+var_8[sp], r5
  FFF52EBE  6105              cmp     #0, r5
  FFF52EC0  213B              bne.b   loc_FFF52EFB  ; XREF OUT: 0xFFF52EFB:loc_FFF52EFB
  FFF52EC2  2E3B              bra.b   loc_FFF52EFD  ; XREF OUT: 0xFFF52EFD:loc_FFF52EFD
loc_FFF52EC4:
  ; XREF IN: 0xFFF52E8D(Code_Near_Jump)
  FFF52EC4  FD6A04            mvfc    psw, r4
  FFF52EC7  6605              mov.l   #0, r5
  FFF52EC9  7D04              btst    #10h, r4
  FFF52ECB  13                beq.s   loc_FFF52ECE  ; XREF OUT: 0xFFF52ECE:loc_FFF52ECE
  FFF52ECC  6615              mov.l   #1, r5
loc_FFF52ECE:
  ; XREF IN: 0xFFF52ECB(Code_Near_Jump)
  FFF52ECE  8305              mov.b   r5, 10h+var_4[sp]
  FFF52ED0  7FB8              clrpsw  i
loc_FFF52ED2:
  ; XREF IN: 0xFFF52ED7(Code_Near_Jump)
  FFF52ED2  FD6A05            mvfc    psw, r5
  FFF52ED5  7D05              btst    #10h, r5
  FFF52ED7  21FB              bne.b   loc_FFF52ED2  ; XREF OUT: 0xFFF52ED2:loc_FFF52ED2
  FFF52ED9  FB4E708208        mov.l   #SCI6_BASE, r4  ; XREF OUT: 0x00088270:SCI6_BASE
  FFF52EDE  B145              movu.b  4[r4], r5
  FFF52EE0  FD74C538          tst     #38h, r5 ; '8'
  FFF52EE4  2012              beq.b   loc_FFF52EF6  ; XREF OUT: 0xFFF52EF6:loc_FFF52EF6
  FFF52EE6  B145              movu.b  4[r4], r5
  FFF52EE8  7625C700          and     #0C7h, r5
  FFF52EEC  8145              mov.b   r5, 4[r4]
loc_FFF52EEE:
  ; XREF IN: 0xFFF52EF4(Code_Near_Jump)
  FFF52EEE  B145              movu.b  4[r4], r5
  FFF52EF0  FD74C538          tst     #38h, r5 ; '8'
  FFF52EF4  21FA              bne.b   loc_FFF52EEE  ; XREF OUT: 0xFFF52EEE:loc_FFF52EEE
loc_FFF52EF6:
  ; XREF IN: 0xFFF52EE4(Code_Near_Jump)
  FFF52EF6  B305              movu.b  10h+var_4[sp], r5
  FFF52EF8  6105              cmp     #0, r5
  FFF52EFA  13                beq.s   loc_FFF52EFD  ; XREF OUT: 0xFFF52EFD:loc_FFF52EFD
loc_FFF52EFB:
  ; XREF IN: 0xFFF52EC0(Code_Near_Jump)
  FFF52EFB  7FA8              setpsw  i
loc_FFF52EFD:
  ; XREF IN: 0xFFF52EC2(Code_Near_Jump), 0xFFF52EFA(Code_Near_Jump)
  FFF52EFD  6704              rtsd    #4
