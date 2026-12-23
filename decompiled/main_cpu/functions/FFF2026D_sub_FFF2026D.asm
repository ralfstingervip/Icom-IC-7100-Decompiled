; ============================================================================
; Function: sub_FFF2026D
; Address:  0xFFF2026D - 0xFFF202A9 (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF20401 (sub_FFF203EA) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF56CD2 (sub_FFF56CD2) [Code_Near_Call]
;   -> 0xFFF4CB2B (sub_FFF4CB2B) [Code_Near_Call]
; ============================================================================

sub_FFF2026D:
  ; XREF IN: 0xFFF20401(Code_Near_Call), 0xFFF7F87C(Data_Offset)
  FFF2026D  7EA6              push.l  r6
  FFF2026F  05BCA503          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF20273  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF20279  6616              mov.l   #1, r6
  FFF2027B  F456              btst    #6, [r5].b
  FFF2027D  2115              bne.b   loc_FFF20292  ; XREF OUT: 0xFFF20292:loc_FFF20292
  FFF2027F  F457              btst    #7, [r5].b
  FFF20281  210E              bne.b   loc_FFF2028F  ; XREF OUT: 0xFFF2028F:loc_FFF2028F
  FFF20283  6101              cmp     #0, r1
  FFF20285  2011              beq.b   loc_FFF20296  ; XREF OUT: 0xFFF20296:loc_FFF20296
  FFF20287  054B6A03          bsr.a   sub_FFF56CD2  ; XREF OUT: 0xFFF56CD2:sub_FFF56CD2
  FFF2028B  6646              mov.l   #4, r6
  FFF2028D  2E17              bra.b   loc_FFF202A4  ; XREF OUT: 0xFFF202A4:loc_FFF202A4
loc_FFF2028F:
  ; XREF IN: 0xFFF20281(Code_Near_Jump)
  FFF2028F  6101              cmp     #0, r1
  FFF20291  15                beq.s   loc_FFF20296  ; XREF OUT: 0xFFF20296:loc_FFF20296
loc_FFF20292:
  ; XREF IN: 0xFFF2027D(Code_Near_Jump)
  FFF20292  6626              mov.l   #2, r6
  FFF20294  2E10              bra.b   loc_FFF202A4  ; XREF OUT: 0xFFF202A4:loc_FFF202A4
loc_FFF20296:
  ; XREF IN: 0xFFF20285(Code_Near_Jump), 0xFFF20291(Code_Near_Jump)
  FFF20296  6601              mov.l   #0, r1
  FFF20298  0593C802          bsr.a   sub_FFF4CB2B  ; XREF OUT: 0xFFF4CB2B:sub_FFF4CB2B
  FFF2029C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF202A2  F054              bset    #4, [r5].b
loc_FFF202A4:
  ; XREF IN: 0xFFF2028D(Code_Near_Jump), 0xFFF20294(Code_Near_Jump)
  FFF202A4  EF61              mov.l   r6, r1
  FFF202A6  3F6601            rtsd    #4, r6-r6
