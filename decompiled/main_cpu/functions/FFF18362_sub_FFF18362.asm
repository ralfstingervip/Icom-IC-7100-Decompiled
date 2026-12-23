; ============================================================================
; Function: sub_FFF18362
; Address:  0xFFF18362 - 0xFFF18384 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BCA4 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF18384 (sub_FFF18384) [Code_Near_Call]
;   -> 0xFFF183A9 (sub_FFF183A9) [Code_Near_Call]
;   -> 0xFFF183B3 (sub_FFF183B3) [Code_Near_Call]
; ============================================================================

sub_FFF18362:
  ; XREF IN: 0xFFF1BCA4(Code_Near_Call)
  FFF18362  FB52BBD50000      mov.l   #byte_D5BB, r5  ; XREF OUT: 0x0000D5BB:byte_D5BB
  FFF18368  5851              movu.b  [r5], r1
  FFF1836A  391A00            bsr.w   sub_FFF18384  ; XREF OUT: 0xFFF18384:sub_FFF18384
  FFF1836D  393C00            bsr.w   sub_FFF183A9  ; XREF OUT: 0xFFF183A9:sub_FFF183A9
  FFF18370  FB52E02C0000      mov.l   #byte_2CE0, r5  ; XREF OUT: 0x00002CE0:byte_2CE0
  FFF18376  D351              mov.w   r1, [r5]
  FFF18378  393B00            bsr.w   sub_FFF183B3  ; XREF OUT: 0xFFF183B3:sub_FFF183B3
  FFF1837B  FB52E02C0000      mov.l   #byte_2CE0, r5  ; XREF OUT: 0x00002CE0:byte_2CE0
  FFF18381  9059              mov.w   r1, 2[r5]
  FFF18383  02                rts
