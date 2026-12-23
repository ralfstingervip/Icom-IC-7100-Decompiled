; ============================================================================
; Function: sub_FFF222FA
; Address:  0xFFF222FA - 0xFFF2234B (size=81 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF2227F (sub_FFF22277) [Code_Near_Call]
;   <- 0xFFF2229C (sub_FFF22294) [Code_Near_Call]
;   <- 0xFFF222BE (sub_FFF222AA) [Code_Near_Jump]
;   <- 0xFFF222C2 (sub_FFF222C0) [Code_Near_Jump]
;   <- 0xFFF222C6 (sub_FFF222C4) [Code_Near_Jump]
; Callees (12):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF222C8 (sub_FFF222C8) [Code_Near_Call]
;   -> 0xFFF06AB2 (sub_FFF06AB2) [Code_Near_Call]
;   -> 0xFFF3EEE5 (sub_FFF3EEE5) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Call]
; ============================================================================

sub_FFF222FA:
  ; XREF IN: 0xFFF2227F(Code_Near_Call), 0xFFF2229C(Code_Near_Call), 0xFFF222BE(Code_Near_Jump), 0xFFF222C2(Code_Near_Jump), 0xFFF222C6(Code_Near_Jump)
  FFF222FA  7EA6              push.l  r6
  FFF222FC  EF16              mov.l   r1, r6
  FFF222FE  0536C601          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF22302  0510C701          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF22306  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF2230C  5A45B105          movu.b  5B1h[r4], r5
  FFF22310  6105              cmp     #0, r5
  FFF22312  2134              bne.b   loc_FFF22346  ; XREF OUT: 0xFFF22346:loc_FFF22346
  FFF22314  39B4FF            bsr.w   sub_FFF222C8  ; XREF OUT: 0xFFF222C8:sub_FFF222C8
  FFF22317  6101              cmp     #0, r1
  FFF22319  202D              beq.b   loc_FFF22346  ; XREF OUT: 0xFFF22346:loc_FFF22346
  FFF2231B  5B61              movu.b  r6, r1
  FFF2231D  059547FE          bsr.a   sub_FFF06AB2  ; XREF OUT: 0xFFF06AB2:sub_FFF06AB2
  FFF22321  05C4CB01          bsr.a   sub_FFF3EEE5  ; XREF OUT: 0xFFF3EEE5:sub_FFF3EEE5
  FFF22325  05463F04          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF22329  054ACE04          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF2232D  05C96504          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF22331  05781DFF          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF22335  0531A201          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF22339  0549A201          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF2233D  056BA201          bsr.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
  FFF22341  6611              mov.l   #1, r1
  FFF22343  3F6601            rtsd    #4, r6-r6
loc_FFF22346:
  ; XREF IN: 0xFFF22312(Code_Near_Jump), 0xFFF22319(Code_Near_Jump)
  FFF22346  6621              mov.l   #2, r1
  FFF22348  3F6601            rtsd    #4, r6-r6
