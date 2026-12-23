; ============================================================================
; Function: sub_FFF62086
; Address:  0xFFF62086 - 0xFFF620A7 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF622BE (sub_FFF62277) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF620A7 (sub_FFF620A7) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CEAE: '------.-m'
; ============================================================================

sub_FFF62086:
  ; XREF IN: 0xFFF622BE(Code_Near_Call)
  FFF62086  6E67              pushm   r6-r7
  FFF62088  EF27              mov.l   r2, r7
  FFF6208A  FB22AECEF9FF      mov.l   #aM_4, r2; "------.-m"  ; XREF OUT: 0xFFF9CEAE:aM_4
  FFF62090  6693              mov.l   #9, r3
  FFF62092  EF16              mov.l   r1, r6
  FFF62094  7F8F              smovf
  FFF62096  7407FFFFFF7F      cmp     #7FFFFFFFh, r7
  FFF6209C  10                beq.s   loc_FFF620A4  ; XREF OUT: 0xFFF620A4:loc_FFF620A4
  FFF6209D  EF61              mov.l   r6, r1
  FFF6209F  EF72              mov.l   r7, r2
  FFF620A1  390600            bsr.w   sub_FFF620A7  ; XREF OUT: 0xFFF620A7:sub_FFF620A7
loc_FFF620A4:
  ; XREF IN: 0xFFF6209C(Code_Near_Jump)
  FFF620A4  3F6702            rtsd    #8, r6-r7
