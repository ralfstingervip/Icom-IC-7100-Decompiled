; ============================================================================
; Function: sub_FFF381F7
; Address:  0xFFF381F7 - 0xFFF38221 (size=42 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF4BC1B (sub_FFF4BC1B) [Code_Near_Call]
;   -> 0xFFF4B9FF (sub_FFF4B9FF) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF381F7:
  ; XREF IN: 0xFFF80320(Data_Offset)
  FFF381F7  7EA6              push.l  r6
  FFF381F9  05223A01          bsr.a   sub_FFF4BC1B  ; XREF OUT: 0xFFF4BC1B:sub_FFF4BC1B
  FFF381FD  6606              mov.l   #0, r6
  FFF381FF  6101              cmp     #0, r1
  FFF38201  211B              bne.b   loc_FFF3821C  ; XREF OUT: 0xFFF3821C:loc_FFF3821C
  FFF38203  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF38209  B0D9              movu.b  3[r5], r1
  FFF3820B  6602              mov.l   #0, r2
  FFF3820D  05F23701          bsr.a   sub_FFF4B9FF  ; XREF OUT: 0xFFF4B9FF:sub_FFF4B9FF
  FFF38211  EF16              mov.l   r1, r6
  FFF38213  FB12E981F3FF      mov.l   #sub_FFF381E9, r1  ; XREF OUT: 0xFFF381E9:sub_FFF381E9
  FFF38219  3943F3            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
loc_FFF3821C:
  ; XREF IN: 0xFFF38201(Code_Near_Jump)
  FFF3821C  EF61              mov.l   r6, r1
  FFF3821E  3F6601            rtsd    #4, r6-r6
