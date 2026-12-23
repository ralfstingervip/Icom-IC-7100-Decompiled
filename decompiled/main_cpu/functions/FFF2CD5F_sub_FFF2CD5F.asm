; ============================================================================
; Function: sub_FFF2CD5F
; Address:  0xFFF2CD5F - 0xFFF2CDC3 (size=100 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2CBDD (sub_FFF2CBC6) [Code_Near_Call]
;   <- 0xFFF55616 (sub_FFF555B3) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2CCA2 (sub_FFF2CCA2) [Code_Near_Call]
;   -> 0xFFF2CCAF (sub_FFF2CCAF) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF2CD5F:
  ; XREF IN: 0xFFF2CBDD(Code_Near_Call), 0xFFF55616(Code_Near_Call)
  FFF2CD5F  6E6B              pushm   r6-r11
  FFF2CD61  6040              sub     #4, sp
  FFF2CD63  EF17              mov.l   r1, r7
  FFF2CD65  EF28              mov.l   r2, r8
  FFF2CD67  5B39              movu.b  r3, r9
  FFF2CD69  EF01              mov.l   sp, r1
  FFF2CD6B  6633              mov.l   #3, r3
  FFF2CD6D  EF72              mov.l   r7, r2
  FFF2CD6F  EF46              mov.l   r4, r6
  FFF2CD71  590B20            movu.b  4+arg_0[sp], r11
  FFF2CD74  660A              mov.l   #0, r10
  FFF2CD76  7F8F              smovf
  FFF2CD78  5B66              movu.b  r6, r6
loc_FFF2CD7A:
  ; XREF IN: 0xFFF2CDA7(Code_Near_Jump)
  FFF2CD7A  6106              cmp     #0, r6
  FFF2CD7C  17                beq.s   loc_FFF2CD83  ; XREF OUT: 0xFFF2CD83:loc_FFF2CD83
  FFF2CD7D  6116              cmp     #1, r6
  FFF2CD7F  200F              beq.b   loc_FFF2CD8E  ; XREF OUT: 0xFFF2CD8E:loc_FFF2CD8E
  FFF2CD81  2E17              bra.b   loc_FFF2CD98  ; XREF OUT: 0xFFF2CD98:loc_FFF2CD98
loc_FFF2CD83:
  ; XREF IN: 0xFFF2CD7C(Code_Near_Jump)
  FFF2CD83  5871              movu.b  [r7], r1
  FFF2CD85  EF92              mov.l   r9, r2
  FFF2CD87  391BFF            bsr.w   sub_FFF2CCA2  ; XREF OUT: 0xFFF2CCA2:sub_FFF2CCA2
  FFF2CD8A  C371              mov.b   r1, [r7]
  FFF2CD8C  2E15              bra.b   loc_FFF2CDA1  ; XREF OUT: 0xFFF2CDA1:loc_FFF2CDA1
loc_FFF2CD8E:
  ; XREF IN: 0xFFF2CD7F(Code_Near_Jump)
  FFF2CD8E  B079              movu.b  1[r7], r1
  FFF2CD90  EF92              mov.l   r9, r2
  FFF2CD92  391DFF            bsr.w   sub_FFF2CCAF  ; XREF OUT: 0xFFF2CCAF:sub_FFF2CCAF
  FFF2CD95  8079              mov.b   r1, 1[r7]
  FFF2CD97  0A                bra.s   loc_FFF2CDA1  ; XREF OUT: 0xFFF2CDA1:loc_FFF2CDA1
loc_FFF2CD98:
  ; XREF IN: 0xFFF2CD81(Code_Near_Jump)
  FFF2CD98  B0F1              movu.b  2[r7], r1
  FFF2CD9A  EF92              mov.l   r9, r2
  FFF2CD9C  3913FF            bsr.w   sub_FFF2CCAF  ; XREF OUT: 0xFFF2CCAF:sub_FFF2CCAF
  FFF2CD9F  80F1              mov.b   r1, 2[r7]
loc_FFF2CDA1:
  ; XREF IN: 0xFFF2CD8C(Code_Near_Jump), 0xFFF2CD97(Code_Near_Jump)
  FFF2CDA1  6018              sub     #1, r8
  FFF2CDA3  5B88              movu.b  r8, r8
  FFF2CDA5  6108              cmp     #0, r8
  FFF2CDA7  21D3              bne.b   loc_FFF2CD7A  ; XREF OUT: 0xFFF2CD7A:loc_FFF2CD7A
  FFF2CDA9  610B              cmp     #0, r11
  FFF2CDAB  1C                bne.s   loc_FFF2CDAF  ; XREF OUT: 0xFFF2CDAF:loc_FFF2CDAF
  FFF2CDAC  3C7200            mov.b   #0, 2[r7]
loc_FFF2CDAF:
  ; XREF IN: 0xFFF2CDAB(Code_Near_Jump)
  FFF2CDAF  EF01              mov.l   sp, r1
  FFF2CDB1  6633              mov.l   #3, r3
  FFF2CDB3  EF72              mov.l   r7, r2
  FFF2CDB5  0546E804          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2CDB9  6101              cmp     #0, r1
  FFF2CDBB  13                beq.s   loc_FFF2CDBE  ; XREF OUT: 0xFFF2CDBE:loc_FFF2CDBE
  FFF2CDBC  661A              mov.l   #1, r10
loc_FFF2CDBE:
  ; XREF IN: 0xFFF2CDBB(Code_Near_Jump)
  FFF2CDBE  EFA1              mov.l   r10, r1
  FFF2CDC0  3F6B07            rtsd    #1Ch, r6-r11
