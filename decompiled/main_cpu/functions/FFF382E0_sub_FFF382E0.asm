; ============================================================================
; Function: sub_FFF382E0
; Address:  0xFFF382E0 - 0xFFF3830A (size=42 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF4BC1B (sub_FFF4BC1B) [Code_Near_Call]
;   -> 0xFFF4BB9C (sub_FFF4BB9C) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF382E0:
  ; XREF IN: 0xFFF80350(Data_Offset)
  FFF382E0  7EA6              push.l  r6
  FFF382E2  05393901          bsr.a   sub_FFF4BC1B  ; XREF OUT: 0xFFF4BC1B:sub_FFF4BC1B
  FFF382E6  6606              mov.l   #0, r6
  FFF382E8  6101              cmp     #0, r1
  FFF382EA  211B              bne.b   loc_FFF38305  ; XREF OUT: 0xFFF38305:loc_FFF38305
  FFF382EC  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF382F2  B0D9              movu.b  3[r5], r1
  FFF382F4  6602              mov.l   #0, r2
  FFF382F6  05A63801          bsr.a   sub_FFF4BB9C  ; XREF OUT: 0xFFF4BB9C:sub_FFF4BB9C
  FFF382FA  EF16              mov.l   r1, r6
  FFF382FC  FB12D282F3FF      mov.l   #sub_FFF382D2, r1  ; XREF OUT: 0xFFF382D2:sub_FFF382D2
  FFF38302  395AF2            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
loc_FFF38305:
  ; XREF IN: 0xFFF382EA(Code_Near_Jump)
  FFF38305  EF61              mov.l   r6, r1
  FFF38307  3F6601            rtsd    #4, r6-r6
