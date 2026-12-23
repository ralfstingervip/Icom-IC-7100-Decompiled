; ============================================================================
; Function: sub_FFF1EEBE
; Address:  0xFFF1EEBE - 0xFFF1EEDF (size=33 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF425CF (sub_FFF425CF) [Code_Near_Call]
;   -> 0xFFF425F8 (sub_FFF425F8) [Code_Near_Call]
;   -> 0xFFF1EEDF (sub_FFF1EEDF) [Code_Near_Call]
;   -> 0xFFF1EF3F (sub_FFF1EF3F) [Code_Near_Call]
; ============================================================================

sub_FFF1EEBE:
  ; XREF IN: 0xFFF7F22C(Data_Offset)
  FFF1EEBE  7EA6              push.l  r6
  FFF1EEC0  050F3702          bsr.a   sub_FFF425CF  ; XREF OUT: 0xFFF425CF:sub_FFF425CF
  FFF1EEC4  6626              mov.l   #2, r6
  FFF1EEC6  6101              cmp     #0, r1
  FFF1EEC8  2112              bne.b   loc_FFF1EEDA  ; XREF OUT: 0xFFF1EEDA:loc_FFF1EEDA
  FFF1EECA  052E3702          bsr.a   sub_FFF425F8  ; XREF OUT: 0xFFF425F8:sub_FFF425F8
  FFF1EECE  6101              cmp     #0, r1
  FFF1EED0  15                beq.s   loc_FFF1EED5  ; XREF OUT: 0xFFF1EED5:loc_FFF1EED5
  FFF1EED1  390E00            bsr.w   sub_FFF1EEDF  ; XREF OUT: 0xFFF1EEDF:sub_FFF1EEDF
  FFF1EED4  0C                bra.s   loc_FFF1EED8  ; XREF OUT: 0xFFF1EED8:loc_FFF1EED8
loc_FFF1EED5:
  ; XREF IN: 0xFFF1EED0(Code_Near_Jump)
  FFF1EED5  396A00            bsr.w   sub_FFF1EF3F  ; XREF OUT: 0xFFF1EF3F:sub_FFF1EF3F
loc_FFF1EED8:
  ; XREF IN: 0xFFF1EED4(Code_Near_Jump)
  FFF1EED8  EF16              mov.l   r1, r6
loc_FFF1EEDA:
  ; XREF IN: 0xFFF1EEC8(Code_Near_Jump)
  FFF1EEDA  EF61              mov.l   r6, r1
  FFF1EEDC  3F6601            rtsd    #4, r6-r6
