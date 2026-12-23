; ============================================================================
; Function: sub_FFF3B68B
; Address:  0xFFF3B68B - 0xFFF3B6A6 (size=27 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF566ED (sub_FFF566ED) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Jump]
; ============================================================================

sub_FFF3B68B:
  ; XREF IN: 0xFFF86C10(Data_Offset)
  FFF3B68B  FB4228340000      mov.l   #byte_3428, r4  ; XREF OUT: 0x00003428:byte_3428
  FFF3B691  F84500            mov.w   #0, [r4]
  FFF3B694  0559B001          bsr.a   sub_FFF566ED  ; XREF OUT: 0xFFF566ED:sub_FFF566ED
  FFF3B698  FB522A340000      mov.l   #byte_342A, r5  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B69E  D351              mov.w   r1, [r5]
  FFF3B6A0  6611              mov.l   #1, r1
  FFF3B6A2  040B02FF          bra.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
