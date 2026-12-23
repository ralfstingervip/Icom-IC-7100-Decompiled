; ============================================================================
; Function: sub_FFF1CB2F
; Address:  0xFFF1CB2F - 0xFFF1CB43 (size=20 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF246FB (sub_FFF246FB) [Code_Near_Call]
;   -> 0xFFF1CB1B (sub_FFF1CB1B) [Code_Near_Call]
; ============================================================================

sub_FFF1CB2F:
  FFF1CB2F  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF1CB35  F055              bset    #5, [r5].b
loc_FFF1CB37:
  ; XREF IN: 0xFFF1CB40(Code_Near_Jump)
  FFF1CB37  05C47B00          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF1CB3B  39E0FF            bsr.w   sub_FFF1CB1B  ; XREF OUT: 0xFFF1CB1B:sub_FFF1CB1B
  FFF1CB3E  6101              cmp     #0, r1
  FFF1CB40  21F7              bne.b   loc_FFF1CB37  ; XREF OUT: 0xFFF1CB37:loc_FFF1CB37
  FFF1CB42  02                rts
