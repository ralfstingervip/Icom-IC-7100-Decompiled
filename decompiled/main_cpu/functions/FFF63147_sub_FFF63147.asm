; ============================================================================
; Function: sub_FFF63147
; Address:  0xFFF63147 - 0xFFF631D0 (size=137 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5E407 (sub_FFF5E2CC) [Code_Near_Call]
;   <- 0xFFF62E6D (sub_FFF62DB2) [Code_Near_Call]
; ============================================================================

sub_FFF63147:
  ; XREF IN: 0xFFF5E407(Code_Near_Call), 0xFFF62E6D(Code_Near_Call)
  FFF63147  6E6B              pushm   r6-r11
  FFF63149  EF4A              mov.l   r4, r10
  FFF6314B  EF3B              mov.l   r3, r11
  FFF6314D  EF2F              mov.l   r2, r15
  FFF6314F  EF19              mov.l   r1, r9
  FFF63151  BB87              movu.w  arg_0[sp], r7
  FFF63153  6606              mov.l   #0, r6
  FFF63155  6102              cmp     #0, r2
  FFF63157  2035              beq.b   loc_FFF6318C  ; XREF OUT: 0xFFF6318C:loc_FFF6318C
  FFF63159  71F1FF            add     #-1, r15, r1
  FFF6315C  719804            add     #4, r9, r8
loc_FFF6315F:
  ; XREF IN: 0xFFF63185(Code_Near_Jump), 0xFFF6318A(Code_Near_Jump)
  FFF6315F  DF66              mov.w   r6, r6
  FFF63161  DF11              mov.w   r1, r1
  FFF63163  4716              cmp     r1, r6
  FFF63165  2A27              bgt.b   loc_FFF6318C  ; XREF OUT: 0xFFF6318C:loc_FFF6318C
  FFF63167  FF2561            add     r6, r1, r5
  FFF6316A  FD748502          div     #2, r5
  FFF6316E  DF55              mov.w   r5, r5
  FFF63170  FDC353            shll    #3, r5, r3
  FFF63173  4B83              add     r8, r3
  FFF63175  EC32              mov.l   [r3], r2
  FFF63177  47A2              cmp     r10, r2
  FFF63179  1D                bne.s   loc_FFF6317E  ; XREF OUT: 0xFFF6317E:loc_FFF6317E
  FFF6317A  EF56              mov.l   r5, r6
  FFF6317C  2E10              bra.b   loc_FFF6318C  ; XREF OUT: 0xFFF6318C:loc_FFF6318C
loc_FFF6317E:
  ; XREF IN: 0xFFF63179(Code_Near_Jump)
  FFF6317E  47A2              cmp     r10, r2
  FFF63180  2207              bgeu.b  loc_FFF63187  ; XREF OUT: 0xFFF63187:loc_FFF63187
  FFF63182  715601            add     #1, r5, r6
  FFF63185  2EDA              bra.b   loc_FFF6315F  ; XREF OUT: 0xFFF6315F:loc_FFF6315F
loc_FFF63187:
  ; XREF IN: 0xFFF63180(Code_Near_Jump)
  FFF63187  7151FF            add     #-1, r5, r1
  FFF6318A  2ED5              bra.b   loc_FFF6315F  ; XREF OUT: 0xFFF6315F:loc_FFF6315F
loc_FFF6318C:
  ; XREF IN: 0xFFF63157(Code_Near_Jump), 0xFFF63165(Code_Near_Jump), 0xFFF6317C(Code_Near_Jump)
  FFF6318C  436F              sub     r6, r15
  FFF6318E  DF66              mov.w   r6, r6
  FFF63190  5FF3              movu.w  r15, r3
  FFF63192  FF0567            sub     r6, r7, r5
  FFF63195  4753              cmp     r5, r3
  FFF63197  2907              blt.b   loc_FFF6319E  ; XREF OUT: 0xFFF6319E:loc_FFF6319E
  FFF63199  FF0367            sub     r6, r7, r3
  FFF6319C  6013              sub     #1, r3
loc_FFF6319E:
  ; XREF IN: 0xFFF63197(Code_Near_Jump)
  FFF6319E  FDC367            shll    #3, r6, r7
  FFF631A1  4B97              add     r9, r7
  FFF631A3  717408            add     #8, r7, r4
  FFF631A6  5F3F              movu.w  r3, r15
  FFF631A8  6C3F              shll    #3, r15
  FFF631AA  4774              cmp     r7, r4
  FFF631AC  2A0C              bgt.b   loc_FFF631B8  ; XREF OUT: 0xFFF631B8:loc_FFF631B8
  FFF631AE  EF41              mov.l   r4, r1
  FFF631B0  EF72              mov.l   r7, r2
  FFF631B2  EFF3              mov.l   r15, r3
  FFF631B4  7F8F              smovf
  FFF631B6  2E10              bra.b   loc_FFF631C6  ; XREF OUT: 0xFFF631C6:loc_FFF631C6
loc_FFF631B8:
  ; XREF IN: 0xFFF631AC(Code_Near_Jump)
  FFF631B8  FF214F            add     r4, r15, r1
  FFF631BB  FF227F            add     r7, r15, r2
  FFF631BE  6011              sub     #1, r1
  FFF631C0  6012              sub     #1, r2
  FFF631C2  EFF3              mov.l   r15, r3
  FFF631C4  7F8B              smovb
loc_FFF631C6:
  ; XREF IN: 0xFFF631B6(Code_Near_Jump)
  FFF631C6  E37B              mov.l   r11, [r7]
  FFF631C8  E77A01            mov.l   r10, 4[r7]
  FFF631CB  5F61              movu.w  r6, r1
  FFF631CD  3F6B06            rtsd    #18h, r6-r11
