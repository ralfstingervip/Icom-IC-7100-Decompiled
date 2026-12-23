; ============================================================================
; Function: sub_FFF37DCC
; Address:  0xFFF37DCC - 0xFFF37DE4 (size=24 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1F374 (sub_FFF1F374) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF37DCC:
  ; XREF IN: 0xFFF80140(Data_Offset)
  FFF37DCC  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37DD2  B0D9              movu.b  3[r5], r1
  FFF37DD4  05A075FE          bsr.a   sub_FFF1F374  ; XREF OUT: 0xFFF1F374:sub_FFF1F374
  FFF37DD8  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF37DDE  397EF7            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF37DE1  6641              mov.l   #4, r1
  FFF37DE3  02                rts
