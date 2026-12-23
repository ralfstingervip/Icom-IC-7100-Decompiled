; ============================================================================
; Function: sub_FFF6CCDE
; Address:  0xFFF6CCDE - 0xFFF6CDD5 (size=247 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6D0EE (sub_FFF6CF6F) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF1AD00 (sub_FFF1AD00) [Code_Near_Call]
; ============================================================================

sub_FFF6CCDE:
  ; XREF IN: 0xFFF6D0EE(Code_Near_Call)
  FFF6CCDE  6E68              pushm   r6-r8
  FFF6CCE0  7100F0            add     #-10h, sp, sp
  FFF6CCE3  EF16              mov.l   r1, r6
  FFF6CCE5  EF01              mov.l   sp, r1
  FFF6CCE7  05F3C8FC          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF6CCEB  5805              movu.b  10h+var_10[sp], r5
  FFF6CCED  FBF238C30000      mov.l   #byte_C338, r15  ; XREF OUT: 0x0000C338:byte_C338
  FFF6CCF3  C10002            mov.b   10h+var_E[sp], 10h+var_10[sp]
  FFF6CCF6  8085              mov.b   r5, 10h+var_E[sp]
  FFF6CCF8  59F5D0            movu.b  0D0h[r15], r5
  FFF6CCFB  6105              cmp     #0, r5
  FFF6CCFD  201E              beq.b   loc_FFF6CD1B  ; XREF OUT: 0xFFF6CD1B:loc_FFF6CD1B
  FFF6CCFF  DCF5              mov.w   [r15], r5
  FFF6CD01  7515FB            mul     #-5, r5
  FFF6CD04  6040              sub     #4, sp
  FFF6CD06  D305              mov.w   r5, 14h+var_14[sp]
  FFF6CD08  710408            add     #14h+var_C, sp, r4
  FFF6CD0B  710304            add     #14h+var_10, sp, r3
  FFF6CD0E  710210            add     #14h+var_4, sp, r2
  FFF6CD11  71010C            add     #14h+var_8, sp, r1
  FFF6CD14  05E8FEFE          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF6CD18  6240              add     #4, sp
  FFF6CD1A  0A                bra.s   loc_FFF6CD24  ; XREF OUT: 0xFFF6CD24:loc_FFF6CD24
loc_FFF6CD1B:
  ; XREF IN: 0xFFF6CCFD(Code_Near_Jump)
  FFF6CD1B  710108            add     #10h+var_8, sp, r1
  FFF6CD1E  EF02              mov.l   sp, r2
  FFF6CD20  6673              mov.l   #7, r3
  FFF6CD22  7F8F              smovf
loc_FFF6CD24:
  ; XREF IN: 0xFFF6CD1A(Code_Near_Jump)
  FFF6CD24  6678              mov.l   #7, r8
  FFF6CD26  710708            add     #10h+var_8, sp, r7
loc_FFF6CD29:
  ; XREF IN: 0xFFF6CD34(Code_Near_Jump)
  FFF6CD29  5871              movu.b  [r7], r1
  FFF6CD2B  052DDCFA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6CD2F  FD2071            mov.b   r1, [r7+]
  FFF6CD32  6018              sub     #1, r8
  FFF6CD34  21F5              bne.b   loc_FFF6CD29  ; XREF OUT: 0xFFF6CD29:loc_FFF6CD29
  FFF6CD36  754532            mov.l   #32h, r5 ; '2'
  FFF6CD39  FD2065            mov.b   r5, [r6+]
  FFF6CD3C  754530            mov.l   #30h, r5 ; '0'
  FFF6CD3F  FD2065            mov.b   r5, [r6+]
  FFF6CD42  71020A            add     #10h+var_6, sp, r2
  FFF6CD45  6613              mov.l   #1, r3
  FFF6CD47  EF61              mov.l   r6, r1
  FFF6CD49  6226              add     #2, r6
  FFF6CD4B  05B5DFFA          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF6CD4F  710209            add     #10h+var_7, sp, r2
  FFF6CD52  6613              mov.l   #1, r3
  FFF6CD54  EF61              mov.l   r6, r1
  FFF6CD56  6226              add     #2, r6
  FFF6CD58  05A8DFFA          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF6CD5C  710208            add     #10h+var_8, sp, r2
  FFF6CD5F  6613              mov.l   #1, r3
  FFF6CD61  EF61              mov.l   r6, r1
  FFF6CD63  059DDFFA          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF6CD67  6226              add     #2, r6
  FFF6CD69  754420            mov.l   #20h, r4 ; ' '
  FFF6CD6C  FD2064            mov.b   r4, [r6+]
  FFF6CD6F  71020C            add     #10h+var_4, sp, r2
  FFF6CD72  6613              mov.l   #1, r3
  FFF6CD74  EF61              mov.l   r6, r1
  FFF6CD76  058ADFFA          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF6CD7A  5865              movu.b  [r6], r5
  FFF6CD7C  755530            cmp     #30h, r5 ; '0'
  FFF6CD7F  1C                bne.s   loc_FFF6CD83  ; XREF OUT: 0xFFF6CD83:loc_FFF6CD83
  FFF6CD80  F86420            mov.b   #20h, [r6] ; ' '
loc_FFF6CD83:
  ; XREF IN: 0xFFF6CD7F(Code_Near_Jump)
  FFF6CD83  6226              add     #2, r6
  FFF6CD85  75453A            mov.l   #3Ah, r5 ; ':'
  FFF6CD88  FD2065            mov.b   r5, [r6+]
  FFF6CD8B  71020D            add     #10h+var_3, sp, r2
  FFF6CD8E  6613              mov.l   #1, r3
  FFF6CD90  EF61              mov.l   r6, r1
  FFF6CD92  056EDFFA          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF6CD96  6226              add     #2, r6
  FFF6CD98  75453A            mov.l   #3Ah, r5 ; ':'
  FFF6CD9B  FD2065            mov.b   r5, [r6+]
  FFF6CD9E  71020E            add     #10h+var_2, sp, r2
  FFF6CDA1  6613              mov.l   #1, r3
  FFF6CDA3  EF61              mov.l   r6, r1
  FFF6CDA5  055BDFFA          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF6CDA9  FBF238C30000      mov.l   #byte_C338, r15  ; XREF OUT: 0x0000C338:byte_C338
  FFF6CDAF  59F5D0            movu.b  0D0h[r15], r5
  FFF6CDB2  6226              add     #2, r6
  FFF6CDB4  6105              cmp     #0, r5
  FFF6CDB6  201A              beq.b   loc_FFF6CDD0  ; XREF OUT: 0xFFF6CDD0:loc_FFF6CDD0
  FFF6CDB8  754420            mov.l   #20h, r4 ; ' '
  FFF6CDBB  FD2064            mov.b   r4, [r6+]
  FFF6CDBE  754555            mov.l   #55h, r5 ; 'U'
  FFF6CDC1  FD2065            mov.b   r5, [r6+]
  FFF6CDC4  754554            mov.l   #54h, r5 ; 'T'
  FFF6CDC7  FD2065            mov.b   r5, [r6+]
  FFF6CDCA  754543            mov.l   #43h, r5 ; 'C'
  FFF6CDCD  FD2065            mov.b   r5, [r6+]
loc_FFF6CDD0:
  ; XREF IN: 0xFFF6CDB6(Code_Near_Jump)
  FFF6CDD0  EF61              mov.l   r6, r1
  FFF6CDD2  3F6807            rtsd    #1Ch, r6-r8
