; ============================================================================
; Function: sub_FFF35924
; Address:  0xFFF35924 - 0xFFF359A8 (size=132 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6770F (sub_FFF6760A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF358AA (sub_FFF358AA) [Code_Near_Call]
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Call]
;   -> 0xFFF354EB (sub_FFF354EB) [Code_Near_Call]
; ============================================================================

sub_FFF35924:
  ; XREF IN: 0xFFF6770F(Code_Near_Call)
  FFF35924  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3592A  B94D              movu.w  0Ah[r4], r5
  FFF3592C  755538            cmp     #38h, r5 ; '8'
  FFF3592F  16                beq.s   loc_FFF35935  ; XREF OUT: 0xFFF35935:loc_FFF35935
  FFF35930  75553C            cmp     #3Ch, r5 ; '<'
  FFF35933  2174              bne.b   loc_FFF359A7  ; XREF OUT: 0xFFF359A7:loc_FFF359A7
loc_FFF35935:
  ; XREF IN: 0xFFF3592F(Code_Near_Jump)
  FFF35935  3975FF            bsr.w   sub_FFF358AA  ; XREF OUT: 0xFFF358AA:sub_FFF358AA
  FFF35938  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF3593E  B2CD              movu.b  0Bh[r4], r5
  FFF35940  61A5              cmp     #0Ah, r5
  FFF35942  2965              blt.b   loc_FFF359A7  ; XREF OUT: 0xFFF359A7:loc_FFF359A7
  FFF35944  3C4B00            mov.b   #0, 0Bh[r4]
  FFF35947  FB423A340000      mov.l   #byte_343A, r4  ; XREF OUT: 0x0000343A:byte_343A
  FFF3594D  5C41              movu.w  [r4], r1
  FFF3594F  F84500            mov.w   #0, [r4]
  FFF35952  FB3256CCF8FF      mov.l   #unk_FFF8CC56, r3  ; XREF OUT: 0xFFF8CC56:unk_FFF8CC56
  FFF35958  FB224CCCF8FF      mov.l   #unk_FFF8CC4C, r2  ; XREF OUT: 0xFFF8CC4C:unk_FFF8CC4C
  FFF3595E  6654              mov.l   #5, r4
  FFF35960  053A52FE          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF35964  5B11              movu.b  r1, r1
  FFF35966  FD745138          min     #38h, r1 ; '8'
  FFF3596A  FBF28FB10000      mov.l   #byte_B18F, r15  ; XREF OUT: 0x0000B18F:byte_B18F
  FFF35970  C3F1              mov.b   r1, [r15]
  FFF35972  FB225ADA0000      mov.l   #byte_DA5A, r2  ; XREF OUT: 0x0000DA5A:byte_DA5A
  FFF35978  EFF1              mov.l   r15, r1
  FFF3597A  6623              mov.l   #2, r3
  FFF3597C  396FFB            bsr.w   sub_FFF354EB  ; XREF OUT: 0xFFF354EB:sub_FFF354EB
  FFF3597F  FBF28FB10000      mov.l   #byte_B18F, r15  ; XREF OUT: 0x0000B18F:byte_B18F
  FFF35985  59F301            movu.b  1[r15], r3
  FFF35988  FB22BEB10000      mov.l   #byte_B1BE, r2  ; XREF OUT: 0x0000B1BE:byte_B1BE
  FFF3598E  4423              cmp     [r2], r3
  FFF35990  19                bne.s   loc_FFF35999  ; XREF OUT: 0xFFF35999:loc_FFF35999
  FFF35991  59F402            movu.b  2[r15], r4
  FFF35994  452401            cmp     1[r2], r4
  FFF35997  2010              beq.b   loc_FFF359A7  ; XREF OUT: 0xFFF359A7:loc_FFF359A7
loc_FFF35999:
  ; XREF IN: 0xFFF35990(Code_Near_Jump)
  FFF35999  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3599F  F054              bset    #4, [r5].b
  FFF359A1  C323              mov.b   r3, [r2]
  FFF359A3  C5F20201          mov.b   2[r15], 1[r2]
loc_FFF359A7:
  ; XREF IN: 0xFFF35933(Code_Near_Jump), 0xFFF35942(Code_Near_Jump), 0xFFF35997(Code_Near_Jump)
  FFF359A7  02                rts
