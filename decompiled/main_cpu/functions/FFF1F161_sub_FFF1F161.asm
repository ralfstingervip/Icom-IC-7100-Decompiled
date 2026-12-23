; ============================================================================
; Function: sub_FFF1F161
; Address:  0xFFF1F161 - 0xFFF1F179 (size=24 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1F0FD (sub_FFF1F0FD) [Code_Near_Call]
; ============================================================================

sub_FFF1F161:
  ; XREF IN: 0xFFF1F136(Data_Offset)
  FFF1F161  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F167  F55701            btst    #7, 1[r5].b
  FFF1F16A  FCDB52            scgeu.l r5
  FFF1F16D  FD74D501          xor     #1, r5
  FFF1F171  EF51              mov.l   r5, r1
  FFF1F173  398AFF            bsr.w   sub_FFF1F0FD  ; XREF OUT: 0xFFF1F0FD:sub_FFF1F0FD
  FFF1F176  6601              mov.l   #0, r1
  FFF1F178  02                rts
