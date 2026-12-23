; ============================================================================
; Function: sub_FFF3893F
; Address:  0xFFF3893F - 0xFFF3895F (size=32 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF53676 (sub_FFF53676) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF3893F:
  ; XREF IN: 0xFFF80A9C(Data_Offset)
  FFF3893F  7EA6              push.l  r6
  FFF38941  EF16              mov.l   r1, r6
  FFF38943  0533AD01          bsr.a   sub_FFF53676  ; XREF OUT: 0xFFF53676:sub_FFF53676
  FFF38947  6101              cmp     #0, r1
  FFF38949  1D                bne.s   loc_FFF3894E  ; XREF OUT: 0xFFF3894E:loc_FFF3894E
  FFF3894A  F86400            mov.b   #0, [r6]
  FFF3894D  0C                bra.s   loc_FFF38951  ; XREF OUT: 0xFFF38951:loc_FFF38951
loc_FFF3894E:
  ; XREF IN: 0xFFF38949(Code_Near_Jump)
  FFF3894E  F86402            mov.b   #2, [r6]
loc_FFF38951:
  ; XREF IN: 0xFFF3894D(Code_Near_Jump)
  FFF38951  FB123B89F3FF      mov.l   #sub_FFF3893B, r1  ; XREF OUT: 0xFFF3893B:sub_FFF3893B
  FFF38957  3905EC            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF3895A  6611              mov.l   #1, r1
  FFF3895C  3F6601            rtsd    #4, r6-r6
