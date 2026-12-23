; ============================================================================
; Function: sub_FFF055B9
; Address:  0xFFF055B9 - 0xFFF05600 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C341 (sub_FFF1C305) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0551D (sub_FFF0551D) [Code_Near_Call]
; ============================================================================

sub_FFF055B9:
  ; XREF IN: 0xFFF1C341(Code_Near_Call)
  FFF055B9  6E6A              pushm   r6-r10
  FFF055BB  664A              mov.l   #4, r10
  FFF055BD  6609              mov.l   #0, r9
  FFF055BF  FB627B75F9FF      mov.l   #unk_FFF9757B, r6  ; XREF OUT: 0xFFF9757B:unk_FFF9757B
loc_FFF055C5:
  ; XREF IN: 0xFFF055E2(Code_Near_Jump)
  FFF055C5  6638              mov.l   #3, r8
  FFF055C7  EF97              mov.l   r9, r7
loc_FFF055C9:
  ; XREF IN: 0xFFF055DB(Code_Near_Jump)
  FFF055C9  FB1252890000      mov.l   #byte_8952, r1  ; XREF OUT: 0x00008952:byte_8952
  FFF055CF  4B71              add     r7, r1
  FFF055D1  6693              mov.l   #9, r3
  FFF055D3  EF62              mov.l   r6, r2
  FFF055D5  7F8F              smovf
  FFF055D7  6297              add     #9, r7
  FFF055D9  6018              sub     #1, r8
  FFF055DB  21EE              bne.b   loc_FFF055C9  ; XREF OUT: 0xFFF055C9:loc_FFF055C9
  FFF055DD  71991B            add     #1Bh, r9, r9
  FFF055E0  601A              sub     #1, r10
  FFF055E2  21E3              bne.b   loc_FFF055C5  ; XREF OUT: 0xFFF055C5:loc_FFF055C5
  FFF055E4  6607              mov.l   #0, r7
  FFF055E6  6648              mov.l   #4, r8
loc_FFF055E8:
  ; XREF IN: 0xFFF055FB(Code_Near_Jump)
  FFF055E8  6606              mov.l   #0, r6
loc_FFF055EA:
  ; XREF IN: 0xFFF055F5(Code_Near_Jump)
  FFF055EA  EF71              mov.l   r7, r1
  FFF055EC  EF62              mov.l   r6, r2
  FFF055EE  6216              add     #1, r6
  FFF055F0  392DFF            bsr.w   sub_FFF0551D  ; XREF OUT: 0xFFF0551D:sub_FFF0551D
  FFF055F3  6136              cmp     #3, r6
  FFF055F5  29F5              blt.b   loc_FFF055EA  ; XREF OUT: 0xFFF055EA:loc_FFF055EA
  FFF055F7  6217              add     #1, r7
  FFF055F9  6018              sub     #1, r8
  FFF055FB  21ED              bne.b   loc_FFF055E8  ; XREF OUT: 0xFFF055E8:loc_FFF055E8
  FFF055FD  3F6A05            rtsd    #14h, r6-r10
