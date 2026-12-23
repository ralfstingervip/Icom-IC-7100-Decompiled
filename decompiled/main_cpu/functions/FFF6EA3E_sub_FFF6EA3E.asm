; ============================================================================
; Function: sub_FFF6EA3E
; Address:  0xFFF6EA3E - 0xFFF6EAC2 (size=132 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF6E56B (sub_FFF6E4E3) [Code_Near_Call]
;   <- 0xFFF6E594 (sub_FFF6E4E3) [Code_Near_Call]
;   <- 0xFFF6E711 (sub_FFF6E6FD) [Code_Near_Call]
;   <- 0xFFF6EA20 (sub_FFF6E90C) [Code_Near_Call]
;   <- 0xFFF6EB1A (sub_FFF6EAEE) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF6E38E (sub_FFF6E38E) [Code_Near_Call]
;   -> 0xFFF6E3AE (sub_FFF6E3AE) [Code_Near_Call]
;   -> 0xFFF6DE57 (sub_FFF6DE57) [Code_Near_Call]
;   -> 0xFFF6EAC2 (sub_FFF6EAC2) [Code_Near_Call]
;   -> 0xFFF6DDD7 (sub_FFF6DDD7) [Code_Near_Call]
; ============================================================================

sub_FFF6EA3E:
  ; XREF IN: 0xFFF6E56B(Code_Near_Call), 0xFFF6E594(Code_Near_Call), 0xFFF6E711(Code_Near_Call), 0xFFF6EA20(Code_Near_Call), 0xFFF6EB1A(Code_Near_Call)
  FFF6EA3E  6E67              pushm   r6-r7
  FFF6EA40  FB4294270000      mov.l   #byte_2794, r4  ; XREF OUT: 0x00002794:byte_2794
  FFF6EA46  EC45              mov.l   [r4], r5
  FFF6EA48  EF17              mov.l   r1, r7
  FFF6EA4A  6606              mov.l   #0, r6
  FFF6EA4C  7505FF            cmp     #-1, r5
  FFF6EA4F  200E              beq.b   loc_FFF6EA5D  ; XREF OUT: 0xFFF6EA5D:loc_FFF6EA5D
  FFF6EA51  FB1294270000      mov.l   #byte_2794, r1  ; XREF OUT: 0x00002794:byte_2794
  FFF6EA57  6602              mov.l   #0, r2
  FFF6EA59  0535F9FF          bsr.a   sub_FFF6E38E  ; XREF OUT: 0xFFF6E38E:sub_FFF6E38E
loc_FFF6EA5D:
  ; XREF IN: 0xFFF6EA4F(Code_Near_Jump)
  FFF6EA5D  FB4218270000      mov.l   #byte_2718, r4  ; XREF OUT: 0x00002718:byte_2718
  FFF6EA63  AB45              mov.l   30h[r4], r5
  FFF6EA65  6105              cmp     #0, r5
  FFF6EA67  2910              blt.b   loc_FFF6EA77  ; XREF OUT: 0xFFF6EA77:loc_FFF6EA77
  FFF6EA69  F9442C02          mov.b   #2, 2Ch[r4]
  FFF6EA6D  FB1218270000      mov.l   #byte_2718, r1  ; XREF OUT: 0x00002718:byte_2718
  FFF6EA73  053BF9FF          bsr.a   sub_FFF6E3AE  ; XREF OUT: 0xFFF6E3AE:sub_FFF6E3AE
loc_FFF6EA77:
  ; XREF IN: 0xFFF6EA67(Code_Near_Jump)
  FFF6EA77  FB52A0260000      mov.l   #byte_26A0, r5  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6EA7D  F457              btst    #7, [r5].b
  FFF6EA7F  2036              beq.b   loc_FFF6EAB5  ; XREF OUT: 0xFFF6EAB5:loc_FFF6EAB5
  FFF6EA81  F05F              bclr    #7, [r5].b
  FFF6EA83  FB42A0260000      mov.l   #byte_26A0, r4  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6EA89  AAC1              mov.l   28h[r4], r1
  FFF6EA8B  05CCF3FF          bsr.a   sub_FFF6DE57  ; XREF OUT: 0xFFF6DE57:sub_FFF6DE57
  FFF6EA8F  FB42A0260000      mov.l   #byte_26A0, r4  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6EA95  F9460AFF          mov.l   #-1, 28h[r4]
  FFF6EA99  6101              cmp     #0, r1
  FFF6EA9B  2011              beq.b   loc_FFF6EAAC  ; XREF OUT: 0xFFF6EAAC:loc_FFF6EAAC
  FFF6EA9D  FB427C270100      mov.l   #byte_1277C, r4  ; XREF OUT: 0x0001277C:byte_1277C
  FFF6EAA3  C347              mov.b   r7, [r4]
  FFF6EAA5  391D00            bsr.w   sub_FFF6EAC2  ; XREF OUT: 0xFFF6EAC2:sub_FFF6EAC2
  FFF6EAA8  EF16              mov.l   r1, r6
  FFF6EAAA  2E13              bra.b   loc_FFF6EABD  ; XREF OUT: 0xFFF6EABD:loc_FFF6EABD
loc_FFF6EAAC:
  ; XREF IN: 0xFFF6EA9B(Code_Near_Jump)
  FFF6EAAC  052BF3FF          bsr.a   sub_FFF6DDD7  ; XREF OUT: 0xFFF6DDD7:sub_FFF6DDD7
  FFF6EAB0  6101              cmp     #0, r1
  FFF6EAB2  1B                bne.s   loc_FFF6EAB5  ; XREF OUT: 0xFFF6EAB5:loc_FFF6EAB5
  FFF6EAB3  6616              mov.l   #1, r6
loc_FFF6EAB5:
  ; XREF IN: 0xFFF6EA7F(Code_Near_Jump), 0xFFF6EAB2(Code_Near_Jump)
  FFF6EAB5  FB427C270100      mov.l   #byte_1277C, r4  ; XREF OUT: 0x0001277C:byte_1277C
  FFF6EABB  C347              mov.b   r7, [r4]
loc_FFF6EABD:
  ; XREF IN: 0xFFF6EAAA(Code_Near_Jump)
  FFF6EABD  EF61              mov.l   r6, r1
  FFF6EABF  3F6702            rtsd    #8, r6-r7
