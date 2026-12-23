; ============================================================================
; Function: sub_FFF08865
; Address:  0xFFF08865 - 0xFFF0887C (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1F114 (sub_FFF1F114) [Code_Near_Call]
; ============================================================================

sub_FFF08865:
  ; XREF IN: 0xFFF7DA14(Data_Offset)
  FFF08865  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0886B  B0C9              movu.b  3[r4], r1
  FFF0886D  6625              mov.l   #2, r5
  FFF0886F  6121              cmp     #2, r1
  FFF08871  2A08              bgt.b   loc_FFF08879  ; XREF OUT: 0xFFF08879:loc_FFF08879
  FFF08873  05A16801          bsr.a   sub_FFF1F114  ; XREF OUT: 0xFFF1F114:sub_FFF1F114
  FFF08877  6605              mov.l   #0, r5
loc_FFF08879:
  ; XREF IN: 0xFFF08871(Code_Near_Jump)
  FFF08879  EF51              mov.l   r5, r1
  FFF0887B  02                rts
