; ============================================================================
; Function: sub_FFF1F256
; Address:  0xFFF1F256 - 0xFFF1F26E (size=24 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1F1E2 (sub_FFF1F1E2) [Code_Near_Call]
; ============================================================================

sub_FFF1F256:
  ; XREF IN: 0xFFF1F234(Data_Offset)
  FFF1F256  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F25C  F55601            btst    #6, 1[r5].b
  FFF1F25F  FCDB52            scgeu.l r5
  FFF1F262  FD74D501          xor     #1, r5
  FFF1F266  EF51              mov.l   r5, r1
  FFF1F268  397AFF            bsr.w   sub_FFF1F1E2  ; XREF OUT: 0xFFF1F1E2:sub_FFF1F1E2
  FFF1F26B  6601              mov.l   #0, r1
  FFF1F26D  02                rts
