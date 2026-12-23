; ============================================================================
; Function: sub_FFF306D2
; Address:  0xFFF306D2 - 0xFFF306E7 (size=21 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF52032 (sub_FFF52032) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Call]
; ============================================================================

sub_FFF306D2:
  ; XREF IN: 0xFFF81B34(Data_Offset)
  FFF306D2  05601902          bsr.a   sub_FFF52032  ; XREF OUT: 0xFFF52032:sub_FFF52032
  FFF306D6  39EDDF            bsr.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
  FFF306D9  6605              mov.l   #0, r5
  FFF306DB  FB421EB20000      mov.l   #byte_B21E, r4  ; XREF OUT: 0x0000B21E:byte_B21E
  FFF306E1  C345              mov.b   r5, [r4]
  FFF306E3  C74566            mov.b   r5, 66h[r4]
  FFF306E6  02                rts
