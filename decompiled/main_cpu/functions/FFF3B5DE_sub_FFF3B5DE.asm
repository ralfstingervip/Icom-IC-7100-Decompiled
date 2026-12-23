; ============================================================================
; Function: sub_FFF3B5DE
; Address:  0xFFF3B5DE - 0xFFF3B604 (size=38 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF566FB (sub_FFF566FB) [Code_Near_Call]
;   -> 0xFFF56E14 (sub_FFF56E14) [Code_Near_Call]
;   -> 0xFFF566ED (sub_FFF566ED) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B5DE:
  ; XREF IN: 0xFFF86BB0(Data_Offset), 0xFFF86D48(Data_Offset)
  FFF3B5DE  051DB101          bsr.a   sub_FFF566FB  ; XREF OUT: 0xFFF566FB:sub_FFF566FB
  FFF3B5E2  0532B801          bsr.a   sub_FFF56E14  ; XREF OUT: 0xFFF56E14:sub_FFF56E14
  FFF3B5E6  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B5EC  D351              mov.w   r1, [r5]
  FFF3B5EE  05FFB001          bsr.a   sub_FFF566ED  ; XREF OUT: 0xFFF566ED:sub_FFF566ED
  FFF3B5F2  FB522A340000      mov.l   #byte_342A, r5  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B5F8  D351              mov.w   r1, [r5]
  FFF3B5FA  6611              mov.l   #1, r1
  FFF3B5FC  05B102FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B600  04E53DFD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
