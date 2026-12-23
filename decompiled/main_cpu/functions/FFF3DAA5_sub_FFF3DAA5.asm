; ============================================================================
; Function: sub_FFF3DAA5
; Address:  0xFFF3DAA5 - 0xFFF3DB72 (size=205 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF21153 (sub_FFF210FB) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF4CB27 (sub_FFF4CB27) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF57A78 (sub_FFF57A78) [Code_Near_Call]
;   -> 0xFFF3D28B (sub_FFF3D28B) [Code_Near_Call]
;   -> 0xFFF3D0F0 (sub_FFF3D0F0) [Code_Near_Call]
;   -> 0xFFF4D7FE (sub_FFF4D7FE) [Code_Near_Call]
;   -> 0xFFF3DB72 (sub_FFF3DB72) [Code_Near_Call]
;   -> 0xFFF4D72C (sub_FFF4D72C) [Code_Near_Call]
;   -> 0xFFF57A8A (sub_FFF57A8A) [Code_Near_Call]
;   -> 0xFFF3D3B5 (sub_FFF3D3B5) [Code_Near_Call]
; ============================================================================

sub_FFF3DAA5:
  ; XREF IN: 0xFFF21153(Code_Near_Call)
  FFF3DAA5  7EA6              push.l  r6
  FFF3DAA7  7100F0            add     #-10h, sp, sp
  FFF3DAAA  FB62B2360000      mov.l   #byte_36B2, r6  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3DAB0  FB42E9C30000      mov.l   #byte_C3E9, r4  ; XREF OUT: 0x0000C3E9:byte_C3E9
  FFF3DAB6  C4462E            mov.b   [r4], 2Eh[r6]
  FFF3DAB9  C5460230          mov.b   2[r4], 30h[r6]
  FFF3DABD  C546012F          mov.b   1[r4], 2Fh[r6]
  FFF3DAC1  C546032D          mov.b   3[r4], 2Dh[r6]
  FFF3DAC5  0562F000          bsr.a   sub_FFF4CB27  ; XREF OUT: 0xFFF4CB27:sub_FFF4CB27
  FFF3DAC9  6101              cmp     #0, r1
  FFF3DACB  2156              bne.b   loc_FFF3DB21  ; XREF OUT: 0xFFF3DB21:loc_FFF3DB21
  FFF3DACD  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF3DAD3  5855              movu.b  [r5], r5
  FFF3DAD5  FB22D5D30000      mov.l   #byte_D3D5, r2  ; XREF OUT: 0x0000D3D5:byte_D3D5
  FFF3DADB  751524            mul     #24h, r5 ; '$'
  FFF3DADE  4B52              add     r5, r2
  FFF3DAE0  EF01              mov.l   sp, r1
  FFF3DAE2  058BA001          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF3DAE6  EF01              mov.l   sp, r1
  FFF3DAE8  05909F01          bsr.a   sub_FFF57A78  ; XREF OUT: 0xFFF57A78:sub_FFF57A78
  FFF3DAEC  6101              cmp     #0, r1
  FFF3DAEE  201E              beq.b   loc_FFF3DB0C  ; XREF OUT: 0xFFF3DB0C:loc_FFF3DB0C
  FFF3DAF0  FB423FD90000      mov.l   #byte_D93F, r4  ; XREF OUT: 0x0000D93F:byte_D93F
  FFF3DAF6  59612E            movu.b  2Eh[r6], r1
  FFF3DAF9  F84400            mov.b   #0, [r4]
  FFF3DAFC  F9642F00          mov.b   #0, 2Fh[r6]
  FFF3DB00  F86402            mov.b   #2, [r6]
  FFF3DB03  3988F7            bsr.w   sub_FFF3D28B  ; XREF OUT: 0xFFF3D28B:sub_FFF3D28B
  FFF3DB06  39EAF5            bsr.w   sub_FFF3D0F0  ; XREF OUT: 0xFFF3D0F0:sub_FFF3D0F0
  FFF3DB09  3F6605            rtsd    #14h, r6-r6
loc_FFF3DB0C:
  ; XREF IN: 0xFFF3DAEE(Code_Near_Jump)
  FFF3DB0C  EF01              mov.l   sp, r1
  FFF3DB0E  6682              mov.l   #8, r2
  FFF3DB10  05EEFC00          bsr.a   sub_FFF4D7FE  ; XREF OUT: 0xFFF4D7FE:sub_FFF4D7FE
  FFF3DB14  EF01              mov.l   sp, r1
  FFF3DB16  6612              mov.l   #1, r2
  FFF3DB18  395A00            bsr.w   sub_FFF3DB72  ; XREF OUT: 0xFFF3DB72:sub_FFF3DB72
  FFF3DB1B  6101              cmp     #0, r1
  FFF3DB1D  2146              bne.b   loc_FFF3DB63  ; XREF OUT: 0xFFF3DB63:loc_FFF3DB63
  FFF3DB1F  2E50              bra.b   loc_FFF3DB6F  ; XREF OUT: 0xFFF3DB6F:loc_FFF3DB6F
loc_FFF3DB21:
  ; XREF IN: 0xFFF3DACB(Code_Near_Jump)
  FFF3DB21  EF01              mov.l   sp, r1
  FFF3DB23  6682              mov.l   #8, r2
  FFF3DB25  0507FC00          bsr.a   sub_FFF4D72C  ; XREF OUT: 0xFFF4D72C:sub_FFF4D72C
  FFF3DB29  EF01              mov.l   sp, r1
  FFF3DB2B  055F9F01          bsr.a   sub_FFF57A8A  ; XREF OUT: 0xFFF57A8A:sub_FFF57A8A
  FFF3DB2F  6101              cmp     #0, r1
  FFF3DB31  2027              beq.b   loc_FFF3DB58  ; XREF OUT: 0xFFF3DB58:loc_FFF3DB58
  FFF3DB33  F9642F00          mov.b   #0, 2Fh[r6]
  FFF3DB37  754143            mov.l   #43h, r1 ; 'C'
  FFF3DB3A  397BF8            bsr.w   sub_FFF3D3B5  ; XREF OUT: 0xFFF3D3B5:sub_FFF3D3B5
  FFF3DB3D  FB52BE360000      mov.l   #byte_36BE, r5  ; XREF OUT: 0x000036BE:byte_36BE
  FFF3DB43  C351              mov.b   r1, [r5]
  FFF3DB45  754151            mov.l   #51h, r1 ; 'Q'
  FFF3DB48  396DF8            bsr.w   sub_FFF3D3B5  ; XREF OUT: 0xFFF3D3B5:sub_FFF3D3B5
  FFF3DB4B  FB52BE360000      mov.l   #byte_36BE, r5  ; XREF OUT: 0x000036BE:byte_36BE
  FFF3DB51  8059              mov.b   r1, 1[r5]
  FFF3DB53  3C52C0            mov.b   #-40h, 2[r5]
  FFF3DB56  2E0D              bra.b   loc_FFF3DB63  ; XREF OUT: 0xFFF3DB63:loc_FFF3DB63
loc_FFF3DB58:
  ; XREF IN: 0xFFF3DB31(Code_Near_Jump)
  FFF3DB58  EF01              mov.l   sp, r1
  FFF3DB5A  6602              mov.l   #0, r2
  FFF3DB5C  391600            bsr.w   sub_FFF3DB72  ; XREF OUT: 0xFFF3DB72:sub_FFF3DB72
  FFF3DB5F  6101              cmp     #0, r1
  FFF3DB61  200E              beq.b   loc_FFF3DB6F  ; XREF OUT: 0xFFF3DB6F:loc_FFF3DB6F
loc_FFF3DB63:
  ; XREF IN: 0xFFF3DB1D(Code_Near_Jump), 0xFFF3DB56(Code_Near_Jump)
  FFF3DB63  FB423FD90000      mov.l   #byte_D93F, r4  ; XREF OUT: 0x0000D93F:byte_D93F
  FFF3DB69  F84401            mov.b   #1, [r4]
  FFF3DB6C  F86402            mov.b   #2, [r6]
loc_FFF3DB6F:
  ; XREF IN: 0xFFF3DB1F(Code_Near_Jump), 0xFFF3DB61(Code_Near_Jump)
  FFF3DB6F  3F6605            rtsd    #14h, r6-r6
