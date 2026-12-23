; ============================================================================
; Function: sub_FFF4EE96
; Address:  0xFFF4EE96 - 0xFFF4EEB5 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DC20 (sub_FFF4DBF6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4EECD (sub_FFF4EECD) [Code_Near_Call]
; ============================================================================

sub_FFF4EE96:
  ; XREF IN: 0xFFF4DC20(Code_Near_Call)
  FFF4EE96  7EA6              push.l  r6
  FFF4EE98  60C0              sub     #0Ch, sp
  FFF4EE9A  EF01              mov.l   sp, r1
  FFF4EE9C  66C3              mov.l   #0Ch, r3
  FFF4EE9E  754220            mov.l   #20h, r2 ; ' '
  FFF4EEA1  7F88              sstr.b
  FFF4EEA3  6606              mov.l   #0, r6
loc_FFF4EEA5:
  ; XREF IN: 0xFFF4EEB0(Code_Near_Jump)
  FFF4EEA5  EF62              mov.l   r6, r2
  FFF4EEA7  EF01              mov.l   sp, r1
  FFF4EEA9  6216              add     #1, r6
  FFF4EEAB  392200            bsr.w   sub_FFF4EECD  ; XREF OUT: 0xFFF4EECD:sub_FFF4EECD
  FFF4EEAE  6166              cmp     #6, r6
  FFF4EEB0  29F5              blt.b   loc_FFF4EEA5  ; XREF OUT: 0xFFF4EEA5:loc_FFF4EEA5
  FFF4EEB2  3F6604            rtsd    #10h, r6-r6
