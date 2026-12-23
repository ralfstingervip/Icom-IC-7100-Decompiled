; ============================================================================
; Function: sub_FFF4D8B5
; Address:  0xFFF4D8B5 - 0xFFF4D8DB (size=38 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D96C (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4D986 (sub_FFF4D907) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4D23C (sub_FFF4D23C) [Code_Near_Call]
;   -> 0xFFF573DD (sub_FFF573DD) [Code_Near_Call]
;   -> 0xFFF570FC (sub_FFF570FC) [Code_Near_Call]
; ============================================================================

sub_FFF4D8B5:
  ; XREF IN: 0xFFF4D96C(Code_Near_Call), 0xFFF4D986(Code_Near_Call)
  FFF4D8B5  6080              sub     #8, sp
  FFF4D8B7  6621              mov.l   #2, r1
  FFF4D8B9  3983F9            bsr.w   sub_FFF4D23C  ; XREF OUT: 0xFFF4D23C:sub_FFF4D23C
  FFF4D8BC  8101              mov.b   r1, 8+var_4[sp]
  FFF4D8BE  C301              mov.b   r1, 8+var_8[sp]
  FFF4D8C0  051D9B00          bsr.a   sub_FFF573DD  ; XREF OUT: 0xFFF573DD:sub_FFF573DD
  FFF4D8C4  EF13              mov.l   r1, r3
  FFF4D8C6  EF02              mov.l   sp, r2
  FFF4D8C8  710104            add     #8+var_4, sp, r1
  FFF4D8CB  6614              mov.l   #1, r4
  FFF4D8CD  052F9800          bsr.a   sub_FFF570FC  ; XREF OUT: 0xFFF570FC:sub_FFF570FC
  FFF4D8D1  6111              cmp     #1, r1
  FFF4D8D3  14                beq.s   loc_FFF4D8D7  ; XREF OUT: 0xFFF4D8D7:loc_FFF4D8D7
  FFF4D8D4  3C04FF            mov.b   #-1, 8+var_4[sp]
loc_FFF4D8D7:
  ; XREF IN: 0xFFF4D8D3(Code_Near_Jump)
  FFF4D8D7  B101              movu.b  8+var_4[sp], r1
  FFF4D8D9  6702              rtsd    #2
