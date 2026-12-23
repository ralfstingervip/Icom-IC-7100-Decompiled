; ============================================================================
; Function: sub_FFF2F945
; Address:  0xFFF2F945 - 0xFFF2F981 (size=60 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF302AF (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF304AB (sub_FFF30325) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Jump]
; ============================================================================

sub_FFF2F945:
  ; XREF IN: 0xFFF302AF(Code_Near_Call), 0xFFF304AB(Code_Near_Call)
  FFF2F945  6E67              pushm   r6-r7
  FFF2F947  FB4228EAF9FF      mov.l   #a20, r4; "20"  ; XREF OUT: 0xFFF9EA28:a20
  FFF2F94D  D041              mov.w   [r4], [r1]
  FFF2F94F  FB72CE340000      mov.l   #byte_34CE, r7  ; XREF OUT: 0x000034CE:byte_34CE
  FFF2F955  EF16              mov.l   r1, r6
  FFF2F957  717202            add     #2, r7, r2
  FFF2F95A  6221              add     #2, r1
  FFF2F95C  6613              mov.l   #1, r3
  FFF2F95E  0574B3FE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF2F962  3C642F            mov.b   #2Fh, 4[r6] ; '/'
  FFF2F965  717201            add     #1, r7, r2
  FFF2F968  716105            add     #5, r6, r1
  FFF2F96B  6613              mov.l   #1, r3
  FFF2F96D  0565B3FE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF2F971  3C672F            mov.b   #2Fh, 7[r6] ; '/'
  FFF2F974  EF72              mov.l   r7, r2
  FFF2F976  716108            add     #8, r6, r1
  FFF2F979  6613              mov.l   #1, r3
  FFF2F97B  6F67              popm    r6-r7
  FFF2F97D  0455B3FE          bra.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
