; ============================================================================
; Function: sub_FFF6AA19
; Address:  0xFFF6AA19 - 0xFFF6AA4A (size=49 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF6B365 (sub_FFF6B365) [Code_Near_Call]
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF6B337 (sub_FFF6B337) [Code_Near_Call]
;   -> 0xFFF6872F (sub_FFF6872F) [Code_Near_Call]
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
; ============================================================================

sub_FFF6AA19:
  ; XREF IN: 0xFFF7FB14(Data_Offset)
  FFF6AA19  7EA6              push.l  r6
  FFF6AA1B  EF16              mov.l   r1, r6
  FFF6AA1D  6631              mov.l   #3, r1
  FFF6AA1F  394609            bsr.w   sub_FFF6B365  ; XREF OUT: 0xFFF6B365:sub_FFF6B365
  FFF6AA22  399E09            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6AA25  6101              cmp     #0, r1
  FFF6AA27  211B              bne.b   loc_FFF6AA42  ; XREF OUT: 0xFFF6AA42:loc_FFF6AA42
  FFF6AA29  390E09            bsr.w   sub_FFF6B337  ; XREF OUT: 0xFFF6B337:sub_FFF6B337
  FFF6AA2C  6101              cmp     #0, r1
  FFF6AA2E  2114              bne.b   loc_FFF6AA42  ; XREF OUT: 0xFFF6AA42:loc_FFF6AA42
  FFF6AA30  05FFDCFF          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF6AA34  6101              cmp     #0, r1
  FFF6AA36  10                beq.s   loc_FFF6AA3E  ; XREF OUT: 0xFFF6AA3E:loc_FFF6AA3E
  FFF6AA37  05A79BFD          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF6AA3B  6101              cmp     #0, r1
  FFF6AA3D  1D                bne.s   loc_FFF6AA42  ; XREF OUT: 0xFFF6AA42:loc_FFF6AA42
loc_FFF6AA3E:
  ; XREF IN: 0xFFF6AA36(Code_Near_Jump)
  FFF6AA3E  F86401            mov.b   #1, [r6]
  FFF6AA41  0C                bra.s   loc_FFF6AA45  ; XREF OUT: 0xFFF6AA45:loc_FFF6AA45
loc_FFF6AA42:
  ; XREF IN: 0xFFF6AA27(Code_Near_Jump), 0xFFF6AA2E(Code_Near_Jump), 0xFFF6AA3D(Code_Near_Jump)
  FFF6AA42  F86402            mov.b   #2, [r6]
loc_FFF6AA45:
  ; XREF IN: 0xFFF6AA41(Code_Near_Jump)
  FFF6AA45  6601              mov.l   #0, r1
  FFF6AA47  3F6601            rtsd    #4, r6-r6
