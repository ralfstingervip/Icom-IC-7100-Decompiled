; ============================================================================
; Function: sub_FFF3207C
; Address:  0xFFF3207C - 0xFFF32107 (size=139 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF32112 (sub_FFF32107) [Code_Near_Call]
;   <- 0xFFF32123 (sub_FFF32117) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF26BB9 (sub_FFF26BB9) [Code_Near_Call]
; ============================================================================

sub_FFF3207C:
  ; XREF IN: 0xFFF32112(Code_Near_Call), 0xFFF32123(Code_Near_Call)
  FFF3207C  6E6A              pushm   r6-r10
  FFF3207E  6040              sub     #4, sp
  FFF32080  5B11              movu.b  r1, r1
  FFF32082  EF4A              mov.l   r4, r10
  FFF32084  EF27              mov.l   r2, r7
  FFF32086  5B38              movu.b  r3, r8
  FFF32088  754564            mov.l   #64h, r5 ; 'd'
  FFF3208B  6101              cmp     #0, r1
  FFF3208D  1C                bne.s   loc_FFF32091  ; XREF OUT: 0xFFF32091:loc_FFF32091
  FFF3208E  75453C            mov.l   #3Ch, r5 ; '<'
loc_FFF32091:
  ; XREF IN: 0xFFF3208D(Code_Near_Jump)
  FFF32091  ED0F07            mov.l   4+arg_0[sp], r15
  FFF32094  EF59              mov.l   r5, r9
  FFF32096  ECF4              mov.l   [r15], r4
  FFF32098  754620            mov.l   #20h, r6 ; ' '
  FFF3209B  5845              movu.b  [r4], r5
  FFF3209D  6055              sub     #5, r5
  FFF3209F  CF54              mov.b   r5, r4
  FFF320A1  C304              mov.b   r4, 4+var_4[sp]
  FFF320A3  6104              cmp     #0, r4
  FFF320A5  2B07              ble.b   loc_FFF320AC  ; XREF OUT: 0xFFF320AC:loc_FFF320AC
  FFF320A7  75462B            mov.l   #2Bh, r6 ; '+'
  FFF320AA  2E0D              bra.b   loc_FFF320B7  ; XREF OUT: 0xFFF320B7:loc_FFF320B7
loc_FFF320AC:
  ; XREF IN: 0xFFF320A5(Code_Near_Jump)
  FFF320AC  6104              cmp     #0, r4
  FFF320AE  2809              bge.b   loc_FFF320B7  ; XREF OUT: 0xFFF320B7:loc_FFF320B7
  FFF320B0  7E14              neg     r4
  FFF320B2  C304              mov.b   r4, 4+var_4[sp]
  FFF320B4  754614            mov.l   #14h, r6
loc_FFF320B7:
  ; XREF IN: 0xFFF320AA(Code_Near_Jump), 0xFFF320AE(Code_Near_Jump)
  FFF320B7  EF83              mov.l   r8, r3
  FFF320B9  EF71              mov.l   r7, r1
  FFF320BB  754220            mov.l   #20h, r2 ; ' '
  FFF320BE  7F88              sstr.b
  FFF320C0  C376              mov.b   r6, [r7]
  FFF320C2  6040              sub     #4, sp
  FFF320C4  F8090601          mov.w   #106h, 8+var_8[sp]
  FFF320C8  717201            add     #1, r7, r2
  FFF320CB  710104            add     #8+var_4, sp, r1
  FFF320CE  6614              mov.l   #1, r4
  FFF320D0  6603              mov.l   #0, r3
  FFF320D2  05AC2FFF          bsr.a   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF320D6  6240              add     #4, sp
  FFF320D8  EF71              mov.l   r7, r1
  FFF320DA  EF82              mov.l   r8, r2
  FFF320DC  058E92FE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF320E0  EF12              mov.l   r1, r2
  FFF320E2  6644              mov.l   #4, r4
  FFF320E4  754320            mov.l   #20h, r3 ; ' '
  FFF320E7  EF71              mov.l   r7, r1
  FFF320E9  056A5FFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF320ED  6040              sub     #4, sp
  FFF320EF  ED0F08            mov.l   8+arg_0[sp], r15
  FFF320F2  EFA1              mov.l   r10, r1
  FFF320F4  ECF5              mov.l   [r15], r5
  FFF320F6  C1F010            mov.b   10h[r15], 8+var_8[sp]
  FFF320F9  59F40C            movu.b  0Ch[r15], r4
  FFF320FC  5853              movu.b  [r5], r3
  FFF320FE  5B92              movu.b  r9, r2
  FFF32100  05B94AFF          bsr.a   sub_FFF26BB9  ; XREF OUT: 0xFFF26BB9:sub_FFF26BB9
  FFF32104  3F6A07            rtsd    #1Ch, r6-r10
