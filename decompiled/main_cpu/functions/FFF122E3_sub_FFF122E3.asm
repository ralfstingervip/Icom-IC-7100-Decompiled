; ============================================================================
; Function: sub_FFF122E3
; Address:  0xFFF122E3 - 0xFFF12323 (size=64 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF118DD (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF11A04 (sub_FFF110E6) [Code_Near_Call]
;   <- 0xFFF11FAB (sub_FFF11F21) [Code_Near_Call]
;   <- 0xFFF12426 (sub_FFF12419) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF113ED (sub_FFF113ED) [Code_Near_Call]
;   -> 0xFFF12292 (sub_FFF12292) [Code_Near_Call]
; ============================================================================

sub_FFF122E3:
  ; XREF IN: 0xFFF118DD(Code_Near_Call), 0xFFF11A04(Code_Near_Call), 0xFFF11FAB(Code_Near_Call), 0xFFF12426(Code_Near_Call)
  FFF122E3  7EA6              push.l  r6
  FFF122E5  FB62748D0000      mov.l   #byte_8D74, r6  ; XREF OUT: 0x00008D74:byte_8D74
  FFF122EB  F067              bset    #7, [r6].b
  FFF122ED  F06E              bclr    #6, [r6].b
  FFF122EF  3C6100            mov.b   #0, 1[r6]
  FFF122F2  05CEEBFF          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF122F6  75515D            cmp     #5Dh, r1 ; ']'
  FFF122F9  1E                bne.s   loc_FFF122FF  ; XREF OUT: 0xFFF122FF:loc_FFF122FF
  FFF122FA  05F3F0FF          bsr.a   sub_FFF113ED  ; XREF OUT: 0xFFF113ED:sub_FFF113ED
  FFF122FE  0C                bra.s   loc_FFF12302  ; XREF OUT: 0xFFF12302:loc_FFF12302
loc_FFF122FF:
  ; XREF IN: 0xFFF122F9(Code_Near_Jump)
  FFF122FF  3993FF            bsr.w   sub_FFF12292  ; XREF OUT: 0xFFF12292:sub_FFF12292
loc_FFF12302:
  ; XREF IN: 0xFFF122FE(Code_Near_Jump)
  FFF12302  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF12308  59457D            movu.b  7Dh[r4], r5
  FFF1230B  80E1              mov.b   r1, 2[r6]
  FFF1230D  6105              cmp     #0, r5
  FFF1230F  1D                bne.s   loc_FFF12314  ; XREF OUT: 0xFFF12314:loc_FFF12314
  FFF12310  3C6364            mov.b   #64h, 3[r6] ; 'd'
  FFF12313  0C                bra.s   loc_FFF12317  ; XREF OUT: 0xFFF12317:loc_FFF12317
loc_FFF12314:
  ; XREF IN: 0xFFF1230F(Code_Near_Jump)
  FFF12314  3C6332            mov.b   #32h, 3[r6] ; '2'
loc_FFF12317:
  ; XREF IN: 0xFFF12313(Code_Near_Jump)
  FFF12317  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF1231D  3CD300            mov.b   #0, 13h[r5]
  FFF12320  3F6601            rtsd    #4, r6-r6
