; ============================================================================
; Function: sub_FFF44611
; Address:  0xFFF44611 - 0xFFF4463C (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5846D (sub_FFF5842A) [Code_Near_Call]
; ============================================================================

sub_FFF44611:
  ; XREF IN: 0xFFF5846D(Code_Near_Call)
  FFF44611  7EA6              push.l  r6
  FFF44613  FB229EDB0000      mov.l   #byte_DB9E, r2  ; XREF OUT: 0x0000DB9E:byte_DB9E
  FFF44619  6683              mov.l   #8, r3
  FFF4461B  EF16              mov.l   r1, r6
  FFF4461D  7F8F              smovf
  FFF4461F  716108            add     #8, r6, r1
  FFF44622  FB22AEDB0000      mov.l   #byte_DBAE, r2  ; XREF OUT: 0x0000DBAE:byte_DBAE
  FFF44628  6683              mov.l   #8, r3
  FFF4462A  7F8F              smovf
  FFF4462C  716110            add     #10h, r6, r1
  FFF4462F  FB22A6DB0000      mov.l   #byte_DBA6, r2  ; XREF OUT: 0x0000DBA6:byte_DBA6
  FFF44635  6683              mov.l   #8, r3
  FFF44637  7F8F              smovf
  FFF44639  3F6601            rtsd    #4, r6-r6
