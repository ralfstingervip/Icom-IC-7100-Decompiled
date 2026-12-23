; ============================================================================
; Function: sub_FFF2D854
; Address:  0xFFF2D854 - 0xFFF2D862 (size=93 bytes, chunks=2)
; Callees (1):
;   -> 0xFFF2D7ED (sub_FFF2D841) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF2D854..0xFFF2D862 ---
sub_FFF2D854:
  ; XREF IN: 0xFFF85D24(Data_Offset)
  FFF2D854  EF2F              mov.l   r2, r15
  FFF2D856  EF34              mov.l   r3, r4
  FFF2D858  EF12              mov.l   r1, r2
  FFF2D85A  6611              mov.l   #1, r1
  FFF2D85C  EFF3              mov.l   r15, r3
  FFF2D85E  5B44              movu.b  r4, r4
  FFF2D860  2E8D              bra.b   loc_FFF2D7ED  ; XREF OUT: 0xFFF2D7ED:loc_FFF2D7ED
; --- Chunk 0xFFF2D7ED..0xFFF2D83C ---
loc_FFF2D7ED:
  ; XREF IN: 0xFFF2D84D(Code_Near_Jump), 0xFFF2D860(Code_Near_Jump)
  FFF2D7ED  7EA6              push.l  r6
  FFF2D7EF  6080              sub     #8, sp
  FFF2D7F1  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D7F7  5855              movu.b  [r5], r5
  FFF2D7F9  FB62585BF8FF      mov.l   #unk_FFF85B58, r6  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D7FF  751524            mul     #24h, r5 ; '$'
  FFF2D802  EF23              mov.l   r2, r3
  FFF2D804  E304              mov.l   r4, 0Ch+var_C[sp]
  FFF2D806  C304              mov.b   r4, 0Ch+var_C[sp]
  FFF2D808  4B56              add     r5, r6
  FFF2D80A  6040              sub     #4, sp
  FFF2D80C  F80401            mov.b   #1, 10h+var_10[sp]
  FFF2D80F  710404            add     #10h+var_C, sp, r4
  FFF2D812  710208            add     #10h+var_8, sp, r2
  FFF2D815  5B11              movu.b  r1, r1
  FFF2D817  399702            bsr.w   sub_FFF2DAAE  ; XREF OUT: 0xFFF2DAAE:sub_FFF2DAAE
  FFF2D81A  6240              add     #4, sp
  FFF2D81C  B163              movu.b  4[r6], r3
  FFF2D81E  EC62              mov.l   [r6], r2
  FFF2D820  710104            add     #0Ch+var_8, sp, r1
  FFF2D823  05D8DD04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2D827  6101              cmp     #0, r1
  FFF2D829  200E              beq.b   loc_FFF2D837  ; XREF OUT: 0xFFF2D837:loc_FFF2D837
  FFF2D82B  EC61              mov.l   [r6], r1
  FFF2D82D  B163              movu.b  4[r6], r3
  FFF2D82F  710204            add     #0Ch+var_8, sp, r2
  FFF2D832  7F8F              smovf
  FFF2D834  3903F8            bsr.w   sub_FFF2D037  ; XREF OUT: 0xFFF2D037:sub_FFF2D037
loc_FFF2D837:
  ; XREF IN: 0xFFF2D829(Code_Near_Jump)
  FFF2D837  6611              mov.l   #1, r1
  FFF2D839  3F6603            rtsd    #0Ch, r6-r6
