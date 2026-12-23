; ============================================================================
; Function: sub_FFF6C2C9
; Address:  0xFFF6C2C9 - 0xFFF6C319 (size=80 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6C396 (sub_FFF6C319) [Code_Near_Call]
;   <- 0xFFF6C424 (sub_FFF6C3CA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF6C2C9:
  ; XREF IN: 0xFFF6C396(Code_Near_Call), 0xFFF6C424(Code_Near_Call)
  FFF6C2C9  6E6A              pushm   r6-r10
  FFF6C2CB  EF27              mov.l   r2, r7
  FFF6C2CD  EF1A              mov.l   r1, r10
  FFF6C2CF  6601              mov.l   #0, r1
  FFF6C2D1  EF13              mov.l   r1, r3
  FFF6C2D3  6632              mov.l   #3, r2
  FFF6C2D5  EF74              mov.l   r7, r4
loc_FFF6C2D7:
  ; XREF IN: 0xFFF6C2E3(Code_Near_Jump)
  FFF6C2D7  5845              movu.b  [r4], r5
  FFF6C2D9  755599            cmp     #-67h, r5
  FFF6C2DC  1B                bne.s   loc_FFF6C2DF  ; XREF OUT: 0xFFF6C2DF:loc_FFF6C2DF
  FFF6C2DD  6613              mov.l   #1, r3
loc_FFF6C2DF:
  ; XREF IN: 0xFFF6C2DC(Code_Near_Jump)
  FFF6C2DF  6214              add     #1, r4
  FFF6C2E1  6012              sub     #1, r2
  FFF6C2E3  21F4              bne.b   loc_FFF6C2D7  ; XREF OUT: 0xFFF6C2D7:loc_FFF6C2D7
  FFF6C2E5  6103              cmp     #0, r3
  FFF6C2E7  212F              bne.b   loc_FFF6C316  ; XREF OUT: 0xFFF6C316:loc_FFF6C316
  FFF6C2E9  6606              mov.l   #0, r6
  FFF6C2EB  EF68              mov.l   r6, r8
  FFF6C2ED  6639              mov.l   #3, r9
loc_FFF6C2EF:
  ; XREF IN: 0xFFF6C314(Code_Near_Jump)
  FFF6C2EF  5B66              movu.b  r6, r6
  FFF6C2F1  EF72              mov.l   r7, r2
  FFF6C2F3  FF21A6            add     r10, r6, r1
  FFF6C2F6  6613              mov.l   #1, r3
  FFF6C2F8  05DAE9FA          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF6C2FC  6226              add     #2, r6
  FFF6C2FE  6128              cmp     #2, r8
  FFF6C300  200C              beq.b   loc_FFF6C30C  ; XREF OUT: 0xFFF6C30C:loc_FFF6C30C
  FFF6C302  5B66              movu.b  r6, r6
  FFF6C304  75453A            mov.l   #3Ah, r5 ; ':'
  FFF6C307  FE06A5            mov.b   r5, [r6, r10]
  FFF6C30A  6216              add     #1, r6
loc_FFF6C30C:
  ; XREF IN: 0xFFF6C300(Code_Near_Jump)
  FFF6C30C  6218              add     #1, r8
  FFF6C30E  6217              add     #1, r7
  FFF6C310  6681              mov.l   #8, r1
  FFF6C312  6019              sub     #1, r9
  FFF6C314  21DB              bne.b   loc_FFF6C2EF  ; XREF OUT: 0xFFF6C2EF:loc_FFF6C2EF
loc_FFF6C316:
  ; XREF IN: 0xFFF6C2E7(Code_Near_Jump)
  FFF6C316  3F6A05            rtsd    #14h, r6-r10
