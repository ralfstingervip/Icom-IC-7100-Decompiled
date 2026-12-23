; ============================================================================
; Function: sub_FFF78105
; Address:  0xFFF78105 - 0xFFF78142 (size=61 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF765C8 (sub_FFF76584) [Code_Near_Call]
;   <- 0xFFF7A33A (sub_FFF7A315) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF780B2 (sub_FFF780B2) [Code_Near_Call]
;   -> 0xFFF78099 (sub_FFF78099) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF78105:
  ; XREF IN: 0xFFF765C8(Code_Near_Call), 0xFFF7A33A(Code_Near_Call)
  FFF78105  6E67              pushm   r6-r7
  FFF78107  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF7810D  EC45              mov.l   [r4], r5
  FFF7810F  EF16              mov.l   r1, r6
  FFF78111  EF57              mov.l   r5, r7
  FFF78113  6601              mov.l   #0, r1
  FFF78115  6105              cmp     #0, r5
  FFF78117  2028              beq.b   loc_FFF7813F  ; XREF OUT: 0xFFF7813F:loc_FFF7813F
  FFF78119  EC71              mov.l   [r7], r1
  FFF7811B  051A2400          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF7811F  6611              mov.l   #1, r1
  FFF78121  3947FF            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF78124  6101              cmp     #0, r1
  FFF78126  15                beq.s   loc_FFF7812B  ; XREF OUT: 0xFFF7812B:loc_FFF7812B
  FFF78127  6616              mov.l   #1, r6
  FFF78129  2E0E              bra.b   loc_FFF78137  ; XREF OUT: 0xFFF78137:loc_FFF78137
loc_FFF7812B:
  ; XREF IN: 0xFFF78126(Code_Near_Jump)
  FFF7812B  A8F9              mov.l   0Ch[r7], r1
  FFF7812D  EF62              mov.l   r6, r2
  FFF7812F  3983FF            bsr.w   sub_FFF780B2  ; XREF OUT: 0xFFF780B2:sub_FFF780B2
  FFF78132  EF16              mov.l   r1, r6
  FFF78134  3965FF            bsr.w   sub_FFF78099  ; XREF OUT: 0xFFF78099:sub_FFF78099
loc_FFF78137:
  ; XREF IN: 0xFFF78129(Code_Near_Jump)
  FFF78137  EC71              mov.l   [r7], r1
  FFF78139  05122400          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF7813D  EF61              mov.l   r6, r1
loc_FFF7813F:
  ; XREF IN: 0xFFF78117(Code_Near_Jump)
  FFF7813F  3F6702            rtsd    #8, r6-r7
