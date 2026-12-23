; ============================================================================
; Function: sub_FFF08AAF
; Address:  0xFFF08AAF - 0xFFF08AFC (size=77 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF075B0 (sub_FFF075B0) [Code_Near_Call]
;   -> 0xFFF076D6 (sub_FFF076D6) [Code_Near_Call]
;   -> 0xFFF06B44 (sub_FFF06B44) [Code_Near_Call]
;   -> 0xFFF06BB6 (sub_FFF06BB6) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
; ============================================================================

sub_FFF08AAF:
  ; XREF IN: 0xFFF7DB04(Data_Offset)
  FFF08AAF  7EA6              push.l  r6
  FFF08AB1  7100D8            add     #-28h, sp, sp
  FFF08AB4  FB12C6890000      mov.l   #byte_89C6, r1  ; XREF OUT: 0x000089C6:byte_89C6
  FFF08ABA  EF0F              mov.l   sp, r15
  FFF08ABC  39F4EA            bsr.w   sub_FFF075B0  ; XREF OUT: 0xFFF075B0:sub_FFF075B0
  FFF08ABF  5804              movu.b  28h+var_28[sp], r4
  FFF08AC1  6626              mov.l   #2, r6
  FFF08AC3  6104              cmp     #0, r4
  FFF08AC5  2132              bne.b   loc_FFF08AF7  ; XREF OUT: 0xFFF08AF7:loc_FFF08AF7
  FFF08AC7  710204            add     #28h+var_24, sp, r2
  FFF08ACA  FB12C8890000      mov.l   #byte_89C8, r1  ; XREF OUT: 0x000089C8:byte_89C8
  FFF08AD0  3906EC            bsr.w   sub_FFF076D6  ; XREF OUT: 0xFFF076D6:sub_FFF076D6
  FFF08AD3  6101              cmp     #0, r1
  FFF08AD5  2122              bne.b   loc_FFF08AF7  ; XREF OUT: 0xFFF08AF7:loc_FFF08AF7
  FFF08AD7  A809              mov.l   28h+var_24[sp], r1
  FFF08AD9  056BE0FF          bsr.a   sub_FFF06B44  ; XREF OUT: 0xFFF06B44:sub_FFF06B44
  FFF08ADD  B00C              movu.b  28h+var_27[sp], r4
  FFF08ADF  4714              cmp     r1, r4
  FFF08AE1  2116              bne.b   loc_FFF08AF7  ; XREF OUT: 0xFFF08AF7:loc_FFF08AF7
  FFF08AE3  B082              movu.b  28h+var_26[sp], r2
  FFF08AE5  EF41              mov.l   r4, r1
  FFF08AE7  05CFE0FF          bsr.a   sub_FFF06BB6  ; XREF OUT: 0xFFF06BB6:sub_FFF06BB6
  FFF08AEB  710204            add     #28h+var_24, sp, r2
  FFF08AEE  754324            mov.l   #24h, r3 ; '$'
  FFF08AF1  055CEA00          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF08AF5  6606              mov.l   #0, r6
loc_FFF08AF7:
  ; XREF IN: 0xFFF08AC5(Code_Near_Jump), 0xFFF08AD5(Code_Near_Jump), 0xFFF08AE1(Code_Near_Jump)
  FFF08AF7  EF61              mov.l   r6, r1
  FFF08AF9  3F660B            rtsd    #2Ch, r6-r6
