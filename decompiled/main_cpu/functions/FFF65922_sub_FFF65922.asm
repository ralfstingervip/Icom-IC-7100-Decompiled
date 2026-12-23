; ============================================================================
; Function: sub_FFF65922
; Address:  0xFFF65922 - 0xFFF6593C (size=26 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0E3EB (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF64E03 (sub_FFF64DFE) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
;   -> 0xFFF0E445 (sub_FFF0E445) [Code_Near_Call]
;   -> 0xFFF65898 (sub_FFF65898) [Code_Near_Call]
; ============================================================================

sub_FFF65922:
  ; XREF IN: 0xFFF0E3EB(Code_Near_Call), 0xFFF64E03(Code_Near_Call)
  FFF65922  7EA6              push.l  r6
  FFF65924  EF16              mov.l   r1, r6
  FFF65926  055768FA          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF6592A  6101              cmp     #0, r1
  FFF6592C  10                beq.s   loc_FFF65934  ; XREF OUT: 0xFFF65934:loc_FFF65934
  FFF6592D  05188BFA          bsr.a   sub_FFF0E445  ; XREF OUT: 0xFFF0E445:sub_FFF0E445
  FFF65931  6101              cmp     #0, r1
  FFF65933  16                beq.s   loc_FFF65939  ; XREF OUT: 0xFFF65939:loc_FFF65939
loc_FFF65934:
  ; XREF IN: 0xFFF6592C(Code_Near_Jump)
  FFF65934  5B61              movu.b  r6, r1
  FFF65936  3962FF            bsr.w   sub_FFF65898  ; XREF OUT: 0xFFF65898:sub_FFF65898
loc_FFF65939:
  ; XREF IN: 0xFFF65933(Code_Near_Jump)
  FFF65939  3F6601            rtsd    #4, r6-r6
