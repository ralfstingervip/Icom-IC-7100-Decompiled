; ============================================================================
; Function: sub_FFF3BE81
; Address:  0xFFF3BE81 - 0xFFF3BEB5 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF21AEF (sub_FFF21A70) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3C334 (sub_FFF3C334) [Code_Near_Call]
; ============================================================================

sub_FFF3BE81:
  ; XREF IN: 0xFFF21AEF(Code_Near_Call)
  FFF3BE81  7EA6              push.l  r6
  FFF3BE83  5F11              movu.w  r1, r1
  FFF3BE85  6606              mov.l   #0, r6
  FFF3BE87  75518D            cmp     #-73h, r1
  FFF3BE8A  16                beq.s   loc_FFF3BE90  ; XREF OUT: 0xFFF3BE90:loc_FFF3BE90
  FFF3BE8B  7551C5            cmp     #-3Bh, r1
  FFF3BE8E  210D              bne.b   loc_FFF3BE9B  ; XREF OUT: 0xFFF3BE9B:loc_FFF3BE9B
loc_FFF3BE90:
  ; XREF IN: 0xFFF3BE8A(Code_Near_Jump)
  FFF3BE90  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3BE96  F456              btst    #6, [r5].b
  FFF3BE98  13                beq.s   loc_FFF3BE9B  ; XREF OUT: 0xFFF3BE9B:loc_FFF3BE9B
  FFF3BE99  6616              mov.l   #1, r6
loc_FFF3BE9B:
  ; XREF IN: 0xFFF3BE8E(Code_Near_Jump), 0xFFF3BE98(Code_Near_Jump)
  FFF3BE9B  754183            mov.l   #-7Dh, r1
  FFF3BE9E  399604            bsr.w   sub_FFF3C334  ; XREF OUT: 0xFFF3C334:sub_FFF3C334
  FFF3BEA1  6101              cmp     #0, r1
  FFF3BEA3  200D              beq.b   loc_FFF3BEB0  ; XREF OUT: 0xFFF3BEB0:loc_FFF3BEB0
  FFF3BEA5  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3BEAB  F456              btst    #6, [r5].b
  FFF3BEAD  13                beq.s   loc_FFF3BEB0  ; XREF OUT: 0xFFF3BEB0:loc_FFF3BEB0
  FFF3BEAE  6626              mov.l   #2, r6
loc_FFF3BEB0:
  ; XREF IN: 0xFFF3BEA3(Code_Near_Jump), 0xFFF3BEAD(Code_Near_Jump)
  FFF3BEB0  EF61              mov.l   r6, r1
  FFF3BEB2  3F6601            rtsd    #4, r6-r6
