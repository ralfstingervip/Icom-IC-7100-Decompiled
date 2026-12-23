; ============================================================================
; Function: sub_FFF0CA3F
; Address:  0xFFF0CA3F - 0xFFF0CA6C (size=45 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF0C37C (sub_FFF0C33E) [Code_Near_Call]
;   <- 0xFFF0C61D (sub_FFF0C488) [Code_Near_Call]
;   <- 0xFFF0C74B (sub_FFF0C816) [Code_Near_Call]
;   <- 0xFFF0C7A5 (sub_FFF0C816) [Code_Near_Call]
;   <- 0xFFF0DBFE (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DE71 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DEAF (sub_FFF0C94B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0C186 (sub_FFF0C186) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF0C2E0 (sub_FFF0C2E0) [Code_Near_Jump]
; ============================================================================

sub_FFF0CA3F:
  ; XREF IN: 0xFFF0C37C(Code_Near_Call), 0xFFF0C61D(Code_Near_Call), 0xFFF0C74B(Code_Near_Call), 0xFFF0C7A5(Code_Near_Call), 0xFFF0DBFE(Code_Near_Call), 0xFFF0DE71(Code_Near_Call), 0xFFF0DEAF(Code_Near_Call)
  FFF0CA3F  7EA6              push.l  r6
  FFF0CA41  EF16              mov.l   r1, r6
  FFF0CA43  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0CA49  6651              mov.l   #5, r1
  FFF0CA4B  5B66              movu.b  r6, r6
  FFF0CA4D  F15712            bset    #7, 12h[r5].b
  FFF0CA50  3936F7            bsr.w   sub_FFF0C186  ; XREF OUT: 0xFFF0C186:sub_FFF0C186
  FFF0CA53  6106              cmp     #0, r6
  FFF0CA55  10                beq.s   loc_FFF0CA5D  ; XREF OUT: 0xFFF0CA5D:loc_FFF0CA5D
  FFF0CA56  754114            mov.l   #14h, r1
  FFF0CA59  057791FF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF0CA5D:
  ; XREF IN: 0xFFF0CA55(Code_Near_Jump)
  FFF0CA5D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0CA63  F054              bset    #4, [r5].b
  FFF0CA65  6631              mov.l   #3, r1
  FFF0CA67  7EB6              pop     r6
  FFF0CA69  3877F8            bra.w   sub_FFF0C2E0  ; XREF OUT: 0xFFF0C2E0:sub_FFF0C2E0
