; ============================================================================
; Function: sub_FFF41D48
; Address:  0xFFF41D48 - 0xFFF41D62 (size=26 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF125FB (sub_FFF125FB) [Code_Near_Call]
; ============================================================================

sub_FFF41D48:
  ; XREF IN: 0xFFF875D0(Data_Offset)
  FFF41D48  05B308FD          bsr.a   sub_FFF125FB  ; XREF OUT: 0xFFF125FB:sub_FFF125FB
  FFF41D4C  6101              cmp     #0, r1
  FFF41D4E  2011              beq.b   loc_FFF41D5F  ; XREF OUT: 0xFFF41D5F:loc_FFF41D5F
  FFF41D50  FB522C040000      mov.l   #byte_42C, r5  ; XREF OUT: 0x0000042C:byte_42C
  FFF41D56  6651              mov.l   #5, r1
  FFF41D58  F55702            btst    #7, 2[r5].b
  FFF41D5B  16                beq.s   loc_FFF41D61  ; XREF OUT: 0xFFF41D61:loc_FFF41D61
  FFF41D5C  6641              mov.l   #4, r1
  FFF41D5E  02                rts
loc_FFF41D5F:
  ; XREF IN: 0xFFF41D4E(Code_Near_Jump)
  FFF41D5F  6661              mov.l   #6, r1
loc_FFF41D61:
  ; XREF IN: 0xFFF41D5B(Code_Near_Jump)
  FFF41D61  02                rts
