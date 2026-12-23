; ============================================================================
; Function: sub_FFF0B7D5
; Address:  0xFFF0B7D5 - 0xFFF0B80F (size=58 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
; ============================================================================

sub_FFF0B7D5:
  ; XREF IN: 0xFFF7DCE8(Data_Offset)
  FFF0B7D5  7EA6              push.l  r6
  FFF0B7D7  EF16              mov.l   r1, r6
  FFF0B7D9  055B3103          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF0B7DD  05353203          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF0B7E1  FB22D0D50000      mov.l   #byte_D5D0, r2  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF0B7E7  EF61              mov.l   r6, r1
  FFF0B7E9  6286              add     #8, r6
  FFF0B7EB  0582C304          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF0B7EF  FB22D7D50000      mov.l   #byte_D5D7, r2  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF0B7F5  EF61              mov.l   r6, r1
  FFF0B7F7  6286              add     #8, r6
  FFF0B7F9  0574C304          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF0B7FD  FB22DED50000      mov.l   #byte_D5DE, r2  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF0B803  EF61              mov.l   r6, r1
  FFF0B805  0568C304          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF0B809  716108            add     #8, r6, r1
  FFF0B80C  3F6601            rtsd    #4, r6-r6
