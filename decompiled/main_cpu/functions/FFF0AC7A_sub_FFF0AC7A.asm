; ============================================================================
; Function: sub_FFF0AC7A
; Address:  0xFFF0AC7A - 0xFFF0AC98 (size=34 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF07170 (sub_FFF070F8) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0AB97 (sub_FFF0AB97) [Code_Near_Call]
;   -> 0xFFF0B8D1 (sub_FFF0B8D1) [Code_Near_Call]
;   -> 0xFFF0ABC9 (sub_FFF0ABEF) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0AC7A..0xFFF0AC98 ---
sub_FFF0AC7A:
  ; XREF IN: 0xFFF07170(Code_Near_Call)
  FFF0AC7A  FB52438A0000      mov.l   #byte_8A43, r5  ; XREF OUT: 0x00008A43:byte_8A43
  FFF0AC80  5852              movu.b  [r5], r2
  FFF0AC82  754120            mov.l   #20h, r1 ; ' '
  FFF0AC85  3912FF            bsr.w   sub_FFF0AB97  ; XREF OUT: 0xFFF0AB97:sub_FFF0AB97
  FFF0AC88  F81401            mov.b   #1, [r1]
  FFF0AC8B  6211              add     #1, r1
  FFF0AC8D  F81401            mov.b   #1, [r1]
  FFF0AC90  6211              add     #1, r1
  FFF0AC92  393F0C            bsr.w   sub_FFF0B8D1  ; XREF OUT: 0xFFF0B8D1:sub_FFF0B8D1
  FFF0AC95  3834FF            bra.w   loc_FFF0ABC9  ; XREF OUT: 0xFFF0ABC9:loc_FFF0ABC9
; --- Chunk 0xFFF0ABC9..0xFFF0ABCD ---
loc_FFF0ABC9:
  ; XREF IN: 0xFFF0AC0F(Code_Near_Jump), 0xFFF0AC35(Code_Near_Jump), 0xFFF0AC47(Code_Near_Jump), 0xFFF0AC59(Code_Near_Jump), 0xFFF0AC77(Code_Near_Jump), 0xFFF0AC95(Code_Near_Jump), 0xFFF0ACB3(Code_Near_Jump), 0xFFF0ACC5(Code_Near_Jump), ... (+1)
  FFF0ABC9  F814FD            mov.b   #-3, [r1]
  FFF0ABCC  02                rts
