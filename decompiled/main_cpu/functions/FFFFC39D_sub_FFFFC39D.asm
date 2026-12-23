; ============================================================================
; Function: sub_FFFFC39D
; Address:  0xFFFFC39D - 0xFFFFC3B9 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFC481 (sub_FFFFC3CB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFFFC35C (sub_FFFFC35C) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF00489: '0.00-000'
; ============================================================================

sub_FFFFC39D:
  ; XREF IN: 0xFFFFC481(Code_Near_Call)
  FFFFC39D  7EA6              push.l  r6
  FFFFC39F  6682              mov.l   #8, r2
  FFFFC3A1  39BBFF            bsr.w   sub_FFFFC35C  ; XREF OUT: 0xFFFFC35C:sub_FFFFC35C
  FFFFC3A4  EF16              mov.l   r1, r6
  FFFFC3A6  FB128904F0FF      mov.l   #str_fw_subversion, r1; "0.00-000"  ; XREF OUT: 0xFFF00489:str_fw_subversion
  FFFFC3AC  6682              mov.l   #8, r2
  FFFFC3AE  39AEFF            bsr.w   sub_FFFFC35C  ; XREF OUT: 0xFFFFC35C:sub_FFFFC35C
  FFFFC3B1  4716              cmp     r1, r6
  FFFFC3B3  FCDB13            scltu.l r1
  FFFFC3B6  3F6601            rtsd    #4, r6-r6
