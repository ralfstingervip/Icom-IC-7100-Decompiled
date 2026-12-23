; ============================================================================
; Function: sub_FFF595AA
; Address:  0xFFF595AA - 0xFFF595CA (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF524F3 (sub_FFF52433) [Code_Near_Call]
;   <- 0xFFF59048 (sub_FFF59035) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF58F53 (sub_FFF58F53) [Code_Near_Call]
;   -> 0xFFF594E1 (sub_FFF594E1) [Code_Near_Call]
; ============================================================================

sub_FFF595AA:
  ; XREF IN: 0xFFF524F3(Code_Near_Call), 0xFFF59048(Code_Near_Call)
  FFF595AA  7EA6              push.l  r6
  FFF595AC  5F16              movu.w  r1, r6
  FFF595AE  FB326C430000      mov.l   #byte_436C, r3  ; XREF OUT: 0x0000436C:byte_436C
  FFF595B4  06C436            cmp     [r3].uw, r6
  FFF595B7  2810              bge.b   loc_FFF595C7  ; XREF OUT: 0xFFF595C7:loc_FFF595C7
  FFF595B9  EF61              mov.l   r6, r1
  FFF595BB  3998F9            bsr.w   sub_FFF58F53  ; XREF OUT: 0xFFF58F53:sub_FFF58F53
  FFF595BE  EF12              mov.l   r1, r2
  FFF595C0  6603              mov.l   #0, r3
  FFF595C2  EF61              mov.l   r6, r1
  FFF595C4  391DFF            bsr.w   sub_FFF594E1  ; XREF OUT: 0xFFF594E1:sub_FFF594E1
loc_FFF595C7:
  ; XREF IN: 0xFFF595B7(Code_Near_Jump)
  FFF595C7  3F6601            rtsd    #4, r6-r6
