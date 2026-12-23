; ============================================================================
; Function: sub_FFF43173
; Address:  0xFFF43173 - 0xFFF4320A (size=151 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D13 (sub_FFF28C7C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF43170 (sub_FFF43170) [Code_Near_Call]
; ============================================================================

sub_FFF43173:
  ; XREF IN: 0xFFF28D13(Code_Near_Call)
  FFF43173  7EA6              push.l  r6
  FFF43175  39FBFF            bsr.w   sub_FFF43170  ; XREF OUT: 0xFFF43170:sub_FFF43170
  FFF43178  6606              mov.l   #0, r6
  FFF4317A  6101              cmp     #0, r1
  FFF4317C  202E              beq.b   loc_FFF431AA  ; XREF OUT: 0xFFF431AA:loc_FFF431AA
  FFF4317E  FB5269DB0000      mov.l   #byte_DB69, r5  ; XREF OUT: 0x0000DB69:byte_DB69
  FFF43184  EF54              mov.l   r5, r4
  FFF43186  F457              btst    #7, [r5].b
  FFF43188  2013              beq.b   loc_FFF4319B  ; XREF OUT: 0xFFF4319B:loc_FFF4319B
  FFF4318A  FB3202DA0000      mov.l   #byte_DA02, r3  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF43190  B0B5              movu.b  2[r3], r5
  FFF43192  755514            cmp     #14h, r5
  FFF43195  2926              blt.b   loc_FFF431BB  ; XREF OUT: 0xFFF431BB:loc_FFF431BB
  FFF43197  F04F              bclr    #7, [r4].b
  FFF43199  2E22              bra.b   loc_FFF431BB  ; XREF OUT: 0xFFF431BB:loc_FFF431BB
loc_FFF4319B:
  ; XREF IN: 0xFFF43188(Code_Near_Jump)
  FFF4319B  FB522C040000      mov.l   #byte_42C, r5  ; XREF OUT: 0x0000042C:byte_42C
  FFF431A1  F55503            btst    #5, 3[r5].b
  FFF431A4  2017              beq.b   loc_FFF431BB  ; XREF OUT: 0xFFF431BB:loc_FFF431BB
  FFF431A6  6616              mov.l   #1, r6
  FFF431A8  2E13              bra.b   loc_FFF431BB  ; XREF OUT: 0xFFF431BB:loc_FFF431BB
loc_FFF431AA:
  ; XREF IN: 0xFFF4317C(Code_Near_Jump)
  FFF431AA  FB4269DB0000      mov.l   #byte_DB69, r4  ; XREF OUT: 0x0000DB69:byte_DB69
  FFF431B0  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF431B6  F047              bset    #7, [r4].b
  FFF431B8  3C5200            mov.b   #0, 2[r5]
loc_FFF431BB:
  ; XREF IN: 0xFFF43195(Code_Near_Jump), 0xFFF43199(Code_Near_Jump), 0xFFF431A4(Code_Near_Jump), 0xFFF431A8(Code_Near_Jump)
  FFF431BB  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF431C1  F456              btst    #6, [r5].b
  FFF431C3  2033              beq.b   loc_FFF431F6  ; XREF OUT: 0xFFF431F6:loc_FFF431F6
  FFF431C5  FB522C040000      mov.l   #byte_42C, r5  ; XREF OUT: 0x0000042C:byte_42C
  FFF431CB  F55403            btst    #4, 3[r5].b
  FFF431CE  2011              beq.b   loc_FFF431DF  ; XREF OUT: 0xFFF431DF:loc_FFF431DF
  FFF431D0  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF431D6  3C5100            mov.b   #0, 1[r5]
  FFF431D9  F046              bset    #6, [r4].b
  FFF431DB  6613              mov.l   #1, r3
  FFF431DD  2E1D              bra.b   loc_FFF431FA  ; XREF OUT: 0xFFF431FA:loc_FFF431FA
loc_FFF431DF:
  ; XREF IN: 0xFFF431CE(Code_Near_Jump)
  FFF431DF  F446              btst    #6, [r4].b
  FFF431E1  FCDB52            scgeu.l r5
  FFF431E4  715300            add     #0, r5, r3
  FFF431E7  2013              beq.b   loc_FFF431FA  ; XREF OUT: 0xFFF431FA:loc_FFF431FA
  FFF431E9  FB2243DA0000      mov.l   #byte_DA43, r2  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF431EF  B02D              movu.b  1[r2], r5
  FFF431F1  755514            cmp     #14h, r5
  FFF431F4  2906              blt.b   loc_FFF431FA  ; XREF OUT: 0xFFF431FA:loc_FFF431FA
loc_FFF431F6:
  ; XREF IN: 0xFFF431C3(Code_Near_Jump)
  FFF431F6  F04E              bclr    #6, [r4].b
  FFF431F8  6603              mov.l   #0, r3
loc_FFF431FA:
  ; XREF IN: 0xFFF431DD(Code_Near_Jump), 0xFFF431E7(Code_Near_Jump), 0xFFF431F4(Code_Near_Jump)
  FFF431FA  6103              cmp     #0, r3
  FFF431FC  1C                bne.s   loc_FFF43200  ; XREF OUT: 0xFFF43200:loc_FFF43200
  FFF431FD  6106              cmp     #0, r6
  FFF431FF  1E                bne.s   loc_FFF43205  ; XREF OUT: 0xFFF43205:loc_FFF43205
loc_FFF43200:
  ; XREF IN: 0xFFF431FC(Code_Near_Jump)
  FFF43200  F04D              bclr    #5, [r4].b
  FFF43202  3F6601            rtsd    #4, r6-r6
loc_FFF43205:
  ; XREF IN: 0xFFF431FF(Code_Near_Jump)
  FFF43205  F045              bset    #5, [r4].b
  FFF43207  3F6601            rtsd    #4, r6-r6
