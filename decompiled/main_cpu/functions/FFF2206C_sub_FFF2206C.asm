; ============================================================================
; Function: sub_FFF2206C
; Address:  0xFFF2206C - 0xFFF2207E (size=18 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF2206C:
  ; XREF IN: 0xFFF7F30C(Data_Offset)
  FFF2206C  754121            mov.l   #21h, r1 ; '!'
  FFF2206F  057EA001          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22073  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF22079  F055              bset    #5, [r5].b
  FFF2207B  6611              mov.l   #1, r1
  FFF2207D  02                rts
