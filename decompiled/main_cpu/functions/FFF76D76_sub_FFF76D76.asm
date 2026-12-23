; ============================================================================
; Function: sub_FFF76D76
; Address:  0xFFF76D76 - 0xFFF76DE7 (size=113 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF76ED7 (sub_FFF76EA5) [Code_Near_Call]
;   <- 0xFFF787B2 (sub_FFF78782) [Code_Near_Call]
;   <- 0xFFF78D49 (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF79347 (sub_FFF79322) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF76D3E (sub_FFF76D3E) [Code_Near_Call]
;   -> 0xFFF7A551 (sub_FFF7A551) [Code_Near_Call]
; ============================================================================

sub_FFF76D76:
  ; XREF IN: 0xFFF76ED7(Code_Near_Call), 0xFFF787B2(Code_Near_Call), 0xFFF78D49(Code_Near_Call), 0xFFF79347(Code_Near_Call)
  FFF76D76  6E68              pushm   r6-r8
  FFF76D78  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76D7E  EF18              mov.l   r1, r8
  FFF76D80  EC57              mov.l   [r5], r7
  FFF76D82  39BCFF            bsr.w   sub_FFF76D3E  ; XREF OUT: 0xFFF76D3E:sub_FFF76D3E
  FFF76D85  EF16              mov.l   r1, r6
  FFF76D87  6101              cmp     #0, r1
  FFF76D89  2025              beq.b   loc_FFF76DAE  ; XREF OUT: 0xFFF76DAE:loc_FFF76DAE
  FFF76D8B  0685760B          cmp     2Ch[r7].l, r6
  FFF76D8F  2047              beq.b   loc_FFF76DD6  ; XREF OUT: 0xFFF76DD6:loc_FFF76DD6
  FFF76D91  A96C              mov.l   14h[r6], r4
  FFF76D93  A9E5              mov.l   18h[r6], r5
  FFF76D95  6104              cmp     #0, r4
  FFF76D97  17                beq.s   loc_FFF76D9E  ; XREF OUT: 0xFFF76D9E:loc_FFF76D9E
  FFF76D98  A1C5              mov.l   r5, 18h[r4]
  FFF76D9A  A96C              mov.l   14h[r6], r4
  FFF76D9C  A9E5              mov.l   18h[r6], r5
loc_FFF76D9E:
  ; XREF IN: 0xFFF76D97(Code_Near_Jump)
  FFF76D9E  6105              cmp     #0, r5
  FFF76DA0  14                beq.s   loc_FFF76DA4  ; XREF OUT: 0xFFF76DA4:loc_FFF76DA4
  FFF76DA1  A15C              mov.l   r4, 14h[r5]
  FFF76DA3  0B                bra.s   loc_FFF76DA6  ; XREF OUT: 0xFFF76DA6:loc_FFF76DA6
loc_FFF76DA4:
  ; XREF IN: 0xFFF76DA0(Code_Near_Jump)
  FFF76DA4  A2FC              mov.l   r4, 2Ch[r7]
loc_FFF76DA6:
  ; XREF IN: 0xFFF76DA3(Code_Near_Jump)
  FFF76DA6  3E6500            mov.l   #0, 14h[r6]
  FFF76DA9  3E6600            mov.l   #0, 18h[r6]
  FFF76DAC  2E1A              bra.b   loc_FFF76DC6  ; XREF OUT: 0xFFF76DC6:loc_FFF76DC6
loc_FFF76DAE:
  ; XREF IN: 0xFFF76D89(Code_Near_Jump)
  FFF76DAE  AB76              mov.l   30h[r7], r6
  FFF76DB0  6106              cmp     #0, r6
  FFF76DB2  202B              beq.b   loc_FFF76DDD  ; XREF OUT: 0xFFF76DDD:loc_FFF76DDD
  FFF76DB4  E567050C          mov.l   14h[r6], 30h[r7]
  FFF76DB8  05993700          bsr.a   sub_FFF7A551  ; XREF OUT: 0xFFF7A551:sub_FFF7A551
  FFF76DBC  6605              mov.l   #0, r5
  FFF76DBE  E361              mov.l   r1, [r6]
  FFF76DC0  A0E5              mov.l   r5, 8[r6]
  FFF76DC2  A0ED              mov.l   r5, 0Ch[r6]
  FFF76DC4  A165              mov.l   r5, 10h[r6]
loc_FFF76DC6:
  ; XREF IN: 0xFFF76DAC(Code_Near_Jump)
  FFF76DC6  3E6600            mov.l   #0, 18h[r6]
  FFF76DC9  E5760B05          mov.l   2Ch[r7], 14h[r6]
  FFF76DCD  A2FE              mov.l   r6, 2Ch[r7]
  FFF76DCF  A96D              mov.l   14h[r6], r5
  FFF76DD1  6105              cmp     #0, r5
  FFF76DD3  13                beq.s   loc_FFF76DD6  ; XREF OUT: 0xFFF76DD6:loc_FFF76DD6
  FFF76DD4  A1D6              mov.l   r6, 18h[r5]
loc_FFF76DD6:
  ; XREF IN: 0xFFF76D8F(Code_Near_Jump), 0xFFF76DD3(Code_Near_Jump)
  FFF76DD6  E386              mov.l   r6, [r8]
  FFF76DD8  6601              mov.l   #0, r1
  FFF76DDA  3F6803            rtsd    #0Ch, r6-r8
loc_FFF76DDD:
  ; XREF IN: 0xFFF76DB2(Code_Near_Jump)
  FFF76DDD  F88600            mov.l   #0, [r8]
  FFF76DE0  FB1AF7B9          mov.l   #-4609h, r1
  FFF76DE4  3F6803            rtsd    #0Ch, r6-r8
