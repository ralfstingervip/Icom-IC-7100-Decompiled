; ============================================================================
; Function: sub_FFF3C852
; Address:  0xFFF3C852 - 0xFFF3C86D (size=27 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4B324 (sub_FFF4B324) [Code_Near_Call]
; ============================================================================

sub_FFF3C852:
  ; XREF IN: 0xFFF86BE4(Data_Offset)
  FFF3C852  6E67              pushm   r6-r7
  FFF3C854  EF17              mov.l   r1, r7
  FFF3C856  05CEEA00          bsr.a   sub_FFF4B324  ; XREF OUT: 0xFFF4B324:sub_FFF4B324
  FFF3C85A  6606              mov.l   #0, r6
  FFF3C85C  6111              cmp     #1, r1
  FFF3C85E  1F                bne.s   loc_FFF3C865  ; XREF OUT: 0xFFF3C865:loc_FFF3C865
  FFF3C85F  F87400            mov.b   #0, [r7]
  FFF3C862  6616              mov.l   #1, r6
  FFF3C864  0C                bra.s   loc_FFF3C868  ; XREF OUT: 0xFFF3C868:loc_FFF3C868
loc_FFF3C865:
  ; XREF IN: 0xFFF3C85E(Code_Near_Jump)
  FFF3C865  F87401            mov.b   #1, [r7]
loc_FFF3C868:
  ; XREF IN: 0xFFF3C864(Code_Near_Jump)
  FFF3C868  EF61              mov.l   r6, r1
  FFF3C86A  3F6702            rtsd    #8, r6-r7
