; ============================================================================
; Function: sub_FFF701FA
; Address:  0xFFF701FA - 0xFFF7023B (size=65 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0DF9F (sub_FFF0C94B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6FDFE (sub_FFF6FDFE) [Code_Near_Call]
; ============================================================================

sub_FFF701FA:
  ; XREF IN: 0xFFF0DF9F(Code_Near_Call)
  FFF701FA  7100EC            add     #-14h, sp, sp
  FFF701FD  F80400            mov.b   #0, 14h+var_14[sp]
  FFF70200  7FB8              clrpsw  i
loc_FFF70202:
  ; XREF IN: 0xFFF70207(Code_Near_Jump)
  FFF70202  FD6A05            mvfc    psw, r5
  FFF70205  7D05              btst    #10h, r5
  FFF70207  21FB              bne.b   loc_FFF70202  ; XREF OUT: 0xFFF70202:loc_FFF70202
  FFF70209  FB42B0200100      mov.l   #byte_120B0, r4  ; XREF OUT: 0x000120B0:byte_120B0
  FFF7020F  C5400104          mov.b   1[r4], 14h+var_10[sp]
  FFF70213  C44008            mov.b   [r4], 14h+var_C[sp]
  FFF70216  C540030C          mov.b   3[r4], 14h+var_8[sp]
  FFF7021A  C5400210          mov.b   2[r4], 14h+var_4[sp]
  FFF7021E  7FA8              setpsw  i
  FFF70220  B104              movu.b  14h+var_10[sp], r4
  FFF70222  45040C            cmp     14h+var_8[sp], r4
  FFF70225  210F              bne.b   loc_FFF70234  ; XREF OUT: 0xFFF70234:loc_FFF70234
  FFF70227  B204              movu.b  14h+var_C[sp], r4
  FFF70229  450410            cmp     14h+var_4[sp], r4
  FFF7022C  18                bne.s   loc_FFF70234  ; XREF OUT: 0xFFF70234:loc_FFF70234
  FFF7022D  05D1FBFF          bsr.a   sub_FFF6FDFE  ; XREF OUT: 0xFFF6FDFE:sub_FFF6FDFE
  FFF70231  6101              cmp     #0, r1
  FFF70233  14                beq.s   loc_FFF70237  ; XREF OUT: 0xFFF70237:loc_FFF70237
loc_FFF70234:
  ; XREF IN: 0xFFF70225(Code_Near_Jump), 0xFFF7022C(Code_Near_Jump)
  FFF70234  F80401            mov.b   #1, 14h+var_14[sp]
loc_FFF70237:
  ; XREF IN: 0xFFF70233(Code_Near_Jump)
  FFF70237  5801              movu.b  14h+var_14[sp], r1
  FFF70239  6705              rtsd    #5
