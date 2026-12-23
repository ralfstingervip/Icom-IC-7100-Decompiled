; ============================================================================
; Function: sub_FFF4E555
; Address:  0xFFF4E555 - 0xFFF4E58B (size=67 bytes, chunks=2)
; Callers (5):
;   <- 0xFFF0A260 (sub_FFF0A1FA) [Code_Near_Call]
;   <- 0xFFF346FE (sub_FFF346E2) [Code_Near_Call]
;   <- 0xFFF4C140 (sub_FFF4C0BF) [Code_Near_Call]
;   <- 0xFFF4C319 (sub_FFF4C291) [Code_Near_Call]
;   <- 0xFFF4DC84 (sub_FFF4DC4D) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4EEB5 (sub_FFF4EEB5) [Code_Near_Call]
;   -> 0xFFF47156 (sub_FFF47156) [Code_Near_Call]
;   -> 0xFFF4A2BD (sub_FFF4A2BD) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4E555..0xFFF4E58B ---
sub_FFF4E555:
  ; XREF IN: 0xFFF0A260(Code_Near_Call), 0xFFF346FE(Code_Near_Call), 0xFFF4C140(Code_Near_Call), 0xFFF4C319(Code_Near_Call), 0xFFF4DC84(Code_Near_Call)
  FFF4E555  7EA6              push.l  r6
  FFF4E557  FB3297C70000      mov.l   #byte_C797, r3  ; XREF OUT: 0x0000C797:byte_C797
  FFF4E55D  EF25              mov.l   r2, r5
  FFF4E55F  EF12              mov.l   r1, r2
  FFF4E561  8039              mov.b   r1, 1[r3]
  FFF4E563  FB1222EA0000      mov.l   #byte_EA22, r1  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF4E569  EF16              mov.l   r1, r6
  FFF4E56B  6105              cmp     #0, r5
  FFF4E56D  10                beq.s   loc_FFF4E575  ; XREF OUT: 0xFFF4E575:loc_FFF4E575
  FFF4E56E  66C3              mov.l   #0Ch, r3
  FFF4E570  EF52              mov.l   r5, r2
  FFF4E572  7F8F              smovf
  FFF4E574  0F                bra.s   loc_FFF4E57B  ; XREF OUT: 0xFFF4E57B:loc_FFF4E57B
loc_FFF4E575:
  ; XREF IN: 0xFFF4E56D(Code_Near_Jump)
  FFF4E575  5B22              movu.b  r2, r2
  FFF4E577  053E0900          bsr.a   sub_FFF4EEB5  ; XREF OUT: 0xFFF4EEB5:sub_FFF4EEB5
loc_FFF4E57B:
  ; XREF IN: 0xFFF4E574(Code_Near_Jump)
  FFF4E57B  05DB8BFF          bsr.a   sub_FFF47156  ; XREF OUT: 0xFFF47156:sub_FFF47156
  FFF4E57F  053EBDFF          bsr.a   sub_FFF4A2BD  ; XREF OUT: 0xFFF4A2BD:sub_FFF4A2BD
  FFF4E583  EF61              mov.l   r6, r1
  FFF4E585  7EB6              pop     r6
  FFF4E587  041A56FF          bra.a   loc_FFF43BA1  ; XREF OUT: 0xFFF43BA1:loc_FFF43BA1
; --- Chunk 0xFFF43BA1..0xFFF43BAE ---
loc_FFF43BA1:
  ; XREF IN: 0xFFF4E587(Code_Near_Jump)
  FFF43BA1  EF12              mov.l   r1, r2
  FFF43BA3  FB1272DB0000      mov.l   #byte_DB72, r1  ; XREF OUT: 0x0000DB72:byte_DB72
  FFF43BA9  66C3              mov.l   #0Ch, r3
  FFF43BAB  7F8F              smovf
  FFF43BAD  02                rts
