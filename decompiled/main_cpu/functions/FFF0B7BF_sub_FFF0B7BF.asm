; ============================================================================
; Function: sub_FFF0B7BF
; Address:  0xFFF0B7BF - 0xFFF0B7D5 (size=22 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4E488 (sub_FFF4E488) [Code_Near_Call]
; ============================================================================

sub_FFF0B7BF:
  ; XREF IN: 0xFFF7DCD8(Data_Offset)
  FFF0B7BF  7EA6              push.l  r6
  FFF0B7C1  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF0B7C7  B05A              movu.b  1[r5], r2
  FFF0B7C9  EF16              mov.l   r1, r6
  FFF0B7CB  05BD2C04          bsr.a   sub_FFF4E488  ; XREF OUT: 0xFFF4E488:sub_FFF4E488
  FFF0B7CF  71610C            add     #0Ch, r6, r1
  FFF0B7D2  3F6601            rtsd    #4, r6-r6
