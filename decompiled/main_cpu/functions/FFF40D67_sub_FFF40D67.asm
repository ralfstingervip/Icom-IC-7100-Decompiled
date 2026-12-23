; ============================================================================
; Function: sub_FFF40D67
; Address:  0xFFF40D67 - 0xFFF40DBD (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40F31 (sub_FFF40E55) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4106F (sub_FFF4106F) [Code_Near_Call]
;   -> 0xFFF40D3B (sub_FFF40D3B) [Code_Near_Call]
; ============================================================================

sub_FFF40D67:
  ; XREF IN: 0xFFF40F31(Code_Near_Call)
  FFF40D67  6E6A              pushm   r6-r10
  FFF40D69  FB7236370000      mov.l   #byte_3736, r7  ; XREF OUT: 0x00003736:byte_3736
  FFF40D6F  59791A            movu.b  1Ah[r7], r9
  FFF40D72  B67E              movu.b  19h[r7], r6
  FFF40D74  71781B            add     #1Bh, r7, r8
  FFF40D77  71771A            add     #1Ah, r7, r7
  FFF40D7A  FBA2880A0000      mov.l   #byte_A88, r10  ; XREF OUT: 0x00000A88:byte_A88
  FFF40D80  2E17              bra.b   loc_FFF40D97  ; XREF OUT: 0xFFF40D97:loc_FFF40D97
loc_FFF40D82:
  ; XREF IN: 0xFFF40D99(Code_Near_Jump)
  FFF40D82  FE4981            mov.b   [r9, r8], r1
  FFF40D85  6219              add     #1, r9
  FFF40D87  5B99              movu.b  r9, r9
  FFF40D89  755919            cmp     #19h, r9
  FFF40D8C  2904              blt.b   loc_FFF40D90  ; XREF OUT: 0xFFF40D90:loc_FFF40D90
  FFF40D8E  6609              mov.l   #0, r9
loc_FFF40D90:
  ; XREF IN: 0xFFF40D8C(Code_Near_Jump)
  FFF40D90  C379              mov.b   r9, [r7]
  FFF40D92  39DD02            bsr.w   sub_FFF4106F  ; XREF OUT: 0xFFF4106F:sub_FFF4106F
  FFF40D95  C3A1              mov.b   r1, [r10]
loc_FFF40D97:
  ; XREF IN: 0xFFF40D80(Code_Near_Jump)
  FFF40D97  4796              cmp     r9, r6
  FFF40D99  21E9              bne.b   loc_FFF40D82  ; XREF OUT: 0xFFF40D82:loc_FFF40D82
  FFF40D9B  39A0FF            bsr.w   sub_FFF40D3B  ; XREF OUT: 0xFFF40D3B:sub_FFF40D3B
  FFF40D9E  FB42340A0000      mov.l   #byte_A34, r4  ; XREF OUT: 0x00000A34:byte_A34
  FFF40DA4  5D4565            movu.w  0CAh[r4], r5
  FFF40DA7  6185              cmp     #8, r5
  FFF40DA9  2209              bgeu.b  loc_FFF40DB2  ; XREF OUT: 0xFFF40DB2:loc_FFF40DB2
  FFF40DAB  F944C801          mov.b   #1, 0C8h[r4]
  FFF40DAF  3F6A05            rtsd    #14h, r6-r10
loc_FFF40DB2:
  ; XREF IN: 0xFFF40DA9(Code_Near_Jump)
  FFF40DB2  F944C800          mov.b   #0, 0C8h[r4]
  FFF40DB6  F9456508          mov.w   #8, 0CAh[r4]
  FFF40DBA  3F6A05            rtsd    #14h, r6-r10
