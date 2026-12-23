; ============================================================================
; Function: sub_FFF1B4B4
; Address:  0xFFF1B4B4 - 0xFFF1B4E3 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C003 (sub_FFF6BFEE) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF1B4B4:
  ; XREF IN: 0xFFF6C003(Code_Near_Call)
  FFF1B4B4  7EA6              push.l  r6
  FFF1B4B6  6080              sub     #8, sp
  FFF1B4B8  EF16              mov.l   r1, r6
  FFF1B4BA  EF01              mov.l   sp, r1
  FFF1B4BC  6653              mov.l   #5, r3
  FFF1B4BE  054CF5FF          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF1B4C2  EF02              mov.l   sp, r2
  FFF1B4C4  6653              mov.l   #5, r3
  FFF1B4C6  EF61              mov.l   r6, r1
  FFF1B4C8  050AF8FF          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF1B4CC  EF64              mov.l   r6, r4
  FFF1B4CE  6633              mov.l   #3, r3
  FFF1B4D0  754220            mov.l   #20h, r2 ; ' '
loc_FFF1B4D3:
  ; XREF IN: 0xFFF1B4DE(Code_Near_Jump)
  FFF1B4D3  5845              movu.b  [r4], r5
  FFF1B4D5  755530            cmp     #30h, r5 ; '0'
  FFF1B4D8  18                bne.s   loc_FFF1B4E0  ; XREF OUT: 0xFFF1B4E0:loc_FFF1B4E0
  FFF1B4D9  FD2042            mov.b   r2, [r4+]
  FFF1B4DC  6013              sub     #1, r3
  FFF1B4DE  21F5              bne.b   loc_FFF1B4D3  ; XREF OUT: 0xFFF1B4D3:loc_FFF1B4D3
loc_FFF1B4E0:
  ; XREF IN: 0xFFF1B4D8(Code_Near_Jump)
  FFF1B4E0  3F6603            rtsd    #0Ch, r6-r6
