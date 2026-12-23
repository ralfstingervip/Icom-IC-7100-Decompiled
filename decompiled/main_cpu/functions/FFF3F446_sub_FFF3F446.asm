; ============================================================================
; Function: sub_FFF3F446
; Address:  0xFFF3F446 - 0xFFF3F4A2 (size=92 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF078CC (sub_FFF07847) [Code_Near_Call]
;   <- 0xFFF227CA (sub_FFF22762) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3F3F3 (sub_FFF3F3F3) [Code_Near_Call]
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
; ============================================================================

sub_FFF3F446:
  ; XREF IN: 0xFFF078CC(Code_Near_Call), 0xFFF227CA(Code_Near_Call)
  FFF3F446  7EA6              push.l  r6
  FFF3F448  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3F44E  EF16              mov.l   r1, r6
  FFF3F450  F457              btst    #7, [r5].b
  FFF3F452  1D                bne.s   loc_FFF3F457  ; XREF OUT: 0xFFF3F457:loc_FFF3F457
  FFF3F453  F456              btst    #6, [r5].b
  FFF3F455  2048              beq.b   loc_FFF3F49D  ; XREF OUT: 0xFFF3F49D:loc_FFF3F49D
loc_FFF3F457:
  ; XREF IN: 0xFFF3F452(Code_Near_Jump)
  FFF3F457  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F45D  F457              btst    #7, [r5].b
  FFF3F45F  213E              bne.b   loc_FFF3F49D  ; XREF OUT: 0xFFF3F49D:loc_FFF3F49D
  FFF3F461  F456              btst    #6, [r5].b
  FFF3F463  213A              bne.b   loc_FFF3F49D  ; XREF OUT: 0xFFF3F49D:loc_FFF3F49D
  FFF3F465  FB32BFD30000      mov.l   #byte_D3BF, r3  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3F46B  B13D              movu.b  5[r3], r5
  FFF3F46D  6DD5              shll    #1Dh, r5
  FFF3F46F  69E5              shlr    #1Eh, r5
  FFF3F471  5B54              movu.b  r5, r4
  FFF3F473  6104              cmp     #0, r4
  FFF3F475  2028              beq.b   loc_FFF3F49D  ; XREF OUT: 0xFFF3F49D:loc_FFF3F49D
  FFF3F477  397CFF            bsr.w   sub_FFF3F3F3  ; XREF OUT: 0xFFF3F3F3:sub_FFF3F3F3
  FFF3F47A  FB32BFD30000      mov.l   #byte_D3BF, r3  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3F480  B13D              movu.b  5[r3], r5
  FFF3F482  6DD5              shll    #1Dh, r5
  FFF3F484  69E5              shlr    #1Eh, r5
  FFF3F486  5B54              movu.b  r5, r4
  FFF3F488  EF15              mov.l   r1, r5
  FFF3F48A  6124              cmp     #2, r4
  FFF3F48C  1C                bne.s   loc_FFF3F490  ; XREF OUT: 0xFFF3F490:loc_FFF3F490
  FFF3F48D  FC0715            neg     r1, r5
loc_FFF3F490:
  ; XREF IN: 0xFFF3F48C(Code_Near_Jump)
  FFF3F490  4B56              add     r5, r6
  FFF3F492  EF61              mov.l   r6, r1
  FFF3F494  05ACF0FC          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF3F498  7C71              btst    #7, r1
  FFF3F49A  13                beq.s   loc_FFF3F49D  ; XREF OUT: 0xFFF3F49D:loc_FFF3F49D
  FFF3F49B  6606              mov.l   #0, r6
loc_FFF3F49D:
  ; XREF IN: 0xFFF3F455(Code_Near_Jump), 0xFFF3F45F(Code_Near_Jump), 0xFFF3F463(Code_Near_Jump), 0xFFF3F475(Code_Near_Jump), 0xFFF3F49A(Code_Near_Jump)
  FFF3F49D  EF61              mov.l   r6, r1
  FFF3F49F  3F6601            rtsd    #4, r6-r6
