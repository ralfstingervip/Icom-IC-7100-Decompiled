; ============================================================================
; Function: sub_FFF22BF0
; Address:  0xFFF22BF0 - 0xFFF22C0B (size=27 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22BF0:
  ; XREF IN: 0xFFF22BDD(Data_Offset)
  FFF22BF0  FB4221D90000      mov.l   #byte_D921, r4  ; XREF OUT: 0x0000D921:byte_D921
  FFF22BF6  F84401            mov.b   #1, [r4]
  FFF22BF9  754117            mov.l   #17h, r1
  FFF22BFC  05F19401          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22C00  6601              mov.l   #0, r1
  FFF22C02  FB4221D90000      mov.l   #byte_D921, r4  ; XREF OUT: 0x0000D921:byte_D921
  FFF22C08  C341              mov.b   r1, [r4]
  FFF22C0A  02                rts
