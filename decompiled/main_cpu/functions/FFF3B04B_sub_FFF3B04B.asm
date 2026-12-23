; ============================================================================
; Function: sub_FFF3B04B
; Address:  0xFFF3B04B - 0xFFF3B08F (size=68 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B04B:
  ; XREF IN: 0xFFF85FE0(Data_Offset)
  FFF3B04B  05C5BCFF          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
  FFF3B04F  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3B055  F54232            btst    #2, 32h[r4].b
  FFF3B058  10                beq.s   loc_FFF3B060  ; XREF OUT: 0xFFF3B060:loc_FFF3B060
  FFF3B059  594532            movu.b  32h[r4], r5
  FFF3B05C  6435              and     #3, r5
  FFF3B05E  2E25              bra.b   loc_FFF3B083  ; XREF OUT: 0xFFF3B083:loc_FFF3B083
loc_FFF3B060:
  ; XREF IN: 0xFFF3B058(Code_Near_Jump)
  FFF3B060  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF3B066  5855              movu.b  [r5], r5
  FFF3B068  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3B06E  751524            mul     #24h, r5 ; '$'
  FFF3B071  4B54              add     r5, r4
  FFF3B073  B14B              movu.b  5[r4], r3
  FFF3B075  6D93              shll    #19h, r3
  FFF3B077  69E3              shlr    #1Eh, r3
  FFF3B079  5B34              movu.b  r3, r4
  FFF3B07B  7145FF            add     #-1, r4, r5
  FFF3B07E  6104              cmp     #0, r4
  FFF3B080  1B                bne.s   loc_FFF3B083  ; XREF OUT: 0xFFF3B083:loc_FFF3B083
  FFF3B081  6605              mov.l   #0, r5
loc_FFF3B083:
  ; XREF IN: 0xFFF3B05E(Code_Near_Jump), 0xFFF3B080(Code_Near_Jump)
  FFF3B083  FB420FD60000      mov.l   #byte_D60F, r4  ; XREF OUT: 0x0000D60F:byte_D60F
  FFF3B089  C345              mov.b   r5, [r4]
  FFF3B08B  045A43FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
