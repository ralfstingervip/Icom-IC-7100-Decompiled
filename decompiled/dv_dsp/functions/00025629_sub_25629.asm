; ============================================================================
; Function: sub_25629
; Address:  0x00025629 - 0x00025662 (size=57 bytes, chunks=1)
; Callers (3):
;   <- 0x00021C98 (sub_21BC1) [Code_Near_Call]
;   <- 0x00025751 (sub_25662) [Code_Near_Call]
;   <- 0x000259A6 (sub_258FD) [Code_Near_Call]
; Callees (1):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_25629:
  ; XREF IN: 0x00021C98(Code_Near_Call), 0x00025751(Code_Near_Call), 0x000259A6(Code_Near_Call)
  00025629  4EFF              aadd    #-1, SP
  0002562B  767FFF48          mov     #7FFFh, T0
  0002562F  9EB8              xccpart AR0 <= #0
  00025631  04382A            bcc     loc_2565E, AR0 <= #0  ; XREF OUT: 0x0002565E:loc_2565E
  00025634  2254              mov     T1, T0
  00025636  5340              || mov T0, hi(AC0)
  00025638  2285              mov     AR0, T1
  0002563A  2298              mov     AR1, AR0
  0002563C  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  0002563F  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00025643  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  00025645  3C04              mov     #0, T0
  00025647  9EC5              xccpart T1 > #0
  00025649  044512            bcc     loc_2565E, T1 > #0  ; XREF OUT: 0x0002565E:loc_2565E
  0002564C  5240              mov     T0, hi(AC0)
  0002564E  5C05              sfts    AC0, T1
  00025650  4793              || bset SATD
  00025652  4692              bclr    SATD
  00025654  3501              || neg AC0, AC1
  00025656  7A7FFF0A          mov     #7FFFh << #16, AC0
  0002565A  2410              add     AC1, AC0
  0002565C  4404              mov     hi(AC0), T0
loc_2565E:
  ; XREF IN: 0x00025631(Code_Near_Jump), 0x00025649(Code_Near_Jump)
  0002565E  4E01              aadd    #1, SP
  00025660  4804              ret
