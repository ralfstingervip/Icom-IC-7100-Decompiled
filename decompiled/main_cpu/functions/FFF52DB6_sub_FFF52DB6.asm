; ============================================================================
; Function: sub_FFF52DB6
; Address:  0xFFF52DB6 - 0xFFF52E06 (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF503B9 (sub_FFF503AE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF52E6D (sub_FFF52E6D) [Code_Near_Call]
; ============================================================================

sub_FFF52DB6:
  ; XREF IN: 0xFFF503B9(Code_Near_Call)
  FFF52DB6  6040              sub     #4, sp
  FFF52DB8  E301              mov.l   r1, 4+var_4[sp]
  FFF52DBA  C301              mov.b   r1, 4+var_4[sp]
  FFF52DBC  7FB8              clrpsw  i
loc_FFF52DBE:
  ; XREF IN: 0xFFF52DC3(Code_Near_Jump)
  FFF52DBE  FD6A05            mvfc    psw, r5
  FFF52DC1  7D05              btst    #10h, r5
  FFF52DC3  21FB              bne.b   loc_FFF52DBE  ; XREF OUT: 0xFFF52DBE:loc_FFF52DBE
  FFF52DC5  39A800            bsr.w   sub_FFF52E6D  ; XREF OUT: 0xFFF52E6D:sub_FFF52E6D
  FFF52DC8  6101              cmp     #0, r1
  FFF52DCA  2017              beq.b   loc_FFF52DE1  ; XREF OUT: 0xFFF52DE1:loc_FFF52DE1
  FFF52DCC  5805              movu.b  4+var_4[sp], r5
  FFF52DCE  FB425EEB0000      mov.l   #byte_EB5E, r4  ; XREF OUT: 0x0000EB5E:byte_EB5E
  FFF52DD4  6105              cmp     #0, r5
  FFF52DD6  16                beq.s   loc_FFF52DDC  ; XREF OUT: 0xFFF52DDC:loc_FFF52DDC
  FFF52DD7  F84401            mov.b   #1, [r4]
  FFF52DDA  2E28              bra.b   loc_FFF52E02  ; XREF OUT: 0xFFF52E02:loc_FFF52E02
loc_FFF52DDC:
  ; XREF IN: 0xFFF52DD6(Code_Near_Jump)
  FFF52DDC  3C4101            mov.b   #1, 1[r4]
  FFF52DDF  2E23              bra.b   loc_FFF52E02  ; XREF OUT: 0xFFF52E02:loc_FFF52E02
loc_FFF52DE1:
  ; XREF IN: 0xFFF52DCA(Code_Near_Jump)
  FFF52DE1  FB3E708208        mov.l   #SCI6_BASE, r3  ; XREF OUT: 0x00088270:SCI6_BASE
  FFF52DE6  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF52DEB  F13F02            bclr    #7, 2[r3].b
  FFF52DEE  F158F0            bclr    #0, 0F0h[r5].b
  FFF52DF1  F2581E02          bclr    #0, 21Eh[r5].b
  FFF52DF5  5805              movu.b  4+var_4[sp], r5
  FFF52DF7  754411            mov.l   #11h, r4
  FFF52DFA  6105              cmp     #0, r5
  FFF52DFC  1C                bne.s   loc_FFF52E00  ; XREF OUT: 0xFFF52E00:loc_FFF52E00
  FFF52DFD  754413            mov.l   #13h, r4
loc_FFF52E00:
  ; XREF IN: 0xFFF52DFC(Code_Near_Jump)
  FFF52E00  80BC              mov.b   r4, 3[r3]
loc_FFF52E02:
  ; XREF IN: 0xFFF52DDA(Code_Near_Jump), 0xFFF52DDF(Code_Near_Jump)
  FFF52E02  7FA8              setpsw  i
  FFF52E04  6701              rtsd    #1
