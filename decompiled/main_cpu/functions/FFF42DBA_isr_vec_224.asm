; ============================================================================
; Function: isr_vec_224
; Address:  0xFFF42DBA - 0xFFF42DFF (size=69 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00380 (non-func) [Code_Near_Jump]
; ============================================================================

isr_vec_224:
  ; XREF IN: 0xFFF00380(Code_Near_Jump)
  FFF42DBA  6040              sub     #4, sp
  FFF42DBC  FB42A4020000      mov.l   #byte_2A4, r4  ; XREF OUT: 0x000002A4:byte_2A4
  FFF42DC2  A84B              mov.l   4[r4], r3
  FFF42DC4  6103              cmp     #0, r3
  FFF42DC6  2037              beq.b   loc_FFF42DFD  ; XREF OUT: 0xFFF42DFD:loc_FFF42DFD
  FFF42DC8  EC42              mov.l   [r4], r2
  FFF42DCA  7135FF            add     #-1, r3, r5
  FFF42DCD  4B25              add     r2, r5
  FFF42DCF  5855              movu.b  [r5], r5
  FFF42DD1  FB1E508208        mov.l   #SCI2_BASE, r1  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF42DD6  FBFE007008        mov.l   #ICU_IR_BASE, r15  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF42DDB  7555FD            cmp     #-3, r5
  FFF42DDE  210E              bne.b   loc_FFF42DEC  ; XREF OUT: 0xFFF42DEC:loc_FFF42DEC
  FFF42DE0  F11F02            bclr    #7, 2[r1].b
  FFF42DE3  F2F81C02          bclr    #0, 21Ch[r15].b
  FFF42DE7  3E4100            mov.l   #0, 4[r4]
  FFF42DEA  6701              rtsd    #1
loc_FFF42DEC:
  ; XREF IN: 0xFFF42DDE(Code_Near_Jump)
  FFF42DEC  4B32              add     r3, r2
  FFF42DEE  C42103            mov.b   [r2], 3[r1]
  FFF42DF1  A84D              mov.l   4[r4], r5
  FFF42DF3  6215              add     #1, r5
  FFF42DF5  A04D              mov.l   r5, 4[r4]
  FFF42DF7  C11004            mov.b   4[r1], 4+var_4[sp]
  FFF42DFA  F1F8E0            bclr    #0, 0E0h[r15].b
loc_FFF42DFD:
  ; XREF IN: 0xFFF42DC6(Code_Near_Jump)
  FFF42DFD  6701              rtsd    #1
