; ============================================================================
; Function: sub_FFF0AC5C
; Address:  0xFFF0AC5C - 0xFFF0AC7A (size=34 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF07156 (sub_FFF070F8) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0AB97 (sub_FFF0AB97) [Code_Near_Call]
;   -> 0xFFF0B833 (sub_FFF0B833) [Code_Near_Call]
;   -> 0xFFF0ABC9 (sub_FFF0ABEF) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0AC5C..0xFFF0AC7A ---
sub_FFF0AC5C:
  ; XREF IN: 0xFFF07156(Code_Near_Call)
  FFF0AC5C  FB52438A0000      mov.l   #byte_8A43, r5  ; XREF OUT: 0x00008A43:byte_8A43
  FFF0AC62  5852              movu.b  [r5], r2
  FFF0AC64  754120            mov.l   #20h, r1 ; ' '
  FFF0AC67  3930FF            bsr.w   sub_FFF0AB97  ; XREF OUT: 0xFFF0AB97:sub_FFF0AB97
  FFF0AC6A  F81400            mov.b   #0, [r1]
  FFF0AC6D  6211              add     #1, r1
  FFF0AC6F  F81401            mov.b   #1, [r1]
  FFF0AC72  6211              add     #1, r1
  FFF0AC74  39BF0B            bsr.w   sub_FFF0B833  ; XREF OUT: 0xFFF0B833:sub_FFF0B833
  FFF0AC77  3852FF            bra.w   loc_FFF0ABC9  ; XREF OUT: 0xFFF0ABC9:loc_FFF0ABC9
; --- Chunk 0xFFF0ABC9..0xFFF0ABCD ---
loc_FFF0ABC9:
  ; XREF IN: 0xFFF0AC0F(Code_Near_Jump), 0xFFF0AC35(Code_Near_Jump), 0xFFF0AC47(Code_Near_Jump), 0xFFF0AC59(Code_Near_Jump), 0xFFF0AC77(Code_Near_Jump), 0xFFF0AC95(Code_Near_Jump), 0xFFF0ACB3(Code_Near_Jump), 0xFFF0ACC5(Code_Near_Jump), ... (+1)
  FFF0ABC9  F814FD            mov.b   #-3, [r1]
  FFF0ABCC  02                rts
